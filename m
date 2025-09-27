From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement WSL detection on `pkgs.stdenv.hostPlatform` (`inspect.nix`)
Date: Sat, 27 Sep 2025 07:47:55 +0000
Message-ID: <446380.c3341359253@nixpkgs.nixlore.dev>
In-Reply-To: <446380@nixpkgs.nixlore.dev>
References: <446380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446380#issuecomment-3341359253
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We would not implement it via bash commands.
(It wouldn't make any sense to do so, the build platform can easily differ from the host platform.)
Users are expected to specify the system explicitly.

At that point, you might as well create an option for it, and no detection needs to be done.
