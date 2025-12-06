From: "JonnieCache" <JonnieCache@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stack: Built against deprecated `rio-0.1.23.0` (which has a serious bug), and fails
Date: Sat, 06 Dec 2025 13:29:08 +0000
Message-ID: <467614.c3620372468@nixpkgs.nixlore.dev>
In-Reply-To: <467614@nixpkgs.nixlore.dev>
References: <467614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467614#issuecomment-3620372468
X-GitHub-Login: JonnieCache
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's broken on unstable as well, not just 25.11. I set my flake to 25.05 and stack 3.5.1 works, but haskell-language-server doesnt build.
