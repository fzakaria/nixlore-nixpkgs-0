From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deskflow: Refactor to add Darwin support
Date: Fri, 25 Sep 2026 14:57:25 +0000
Message-ID: <535029.c5834523481@nixpkgs.nixlore.dev>
In-Reply-To: <535029@nixpkgs.nixlore.dev>
References: <535029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535029#issuecomment-5834523481
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FliegendeWurst Can you test again? I applied @levonk's patch, which seems to build on Linux, but it sounds like integration tests might be troublesome. Seeing as Deskflow does this in their upstream CI, I don't _think_ Nixpkgs needs to be overly concerned with those tests.
