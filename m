From: "nielmin" <nielmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rpcs3
Date: Mon, 05 Oct 2026 17:18:55 +0000
Message-ID: <569145.c5999478308@nixpkgs.nixlore.dev>
In-Reply-To: <569145@nixpkgs.nixlore.dev>
References: <569145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569145#issuecomment-5999478308
X-GitHub-Login: nielmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Here](https://github.com/NixOS/nixpkgs/blob/fbc996290b786ccf0c4820e29020aff22ec6c00b/pkgs/by-name/rp/rpcs3/package.nix#L60) is the code where `rpcs3` is failing:
I'm assuming that the person is having trouble fetching one of these repos.
But all of this happens before nix builds `rpcs3`, so this is an access issue with GitHub, which is why I recommended @src441 to add their SSH key and GH personal access token.

>TBH, is it normal to enter Github creds in configuration to install a freely available software ?

Just because software is FOSS doesn't mean hosting is too.
