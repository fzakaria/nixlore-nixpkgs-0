From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: amphetype
Date: Fri, 12 Jun 2026 06:29:11 +0000
Message-ID: <528569.c4688085898@nixpkgs.nixlore.dev>
In-Reply-To: <528569@nixpkgs.nixlore.dev>
References: <528569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528569#issuecomment-4688085898
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has this ever worked on Darwin? qtwayland in the build inputs is specifically linux only so if it has a hard dependency on that then it'll never work. The author states that they haven't performed testing on darwin and there's no concrete evidence directly from the author that it works on darwin
