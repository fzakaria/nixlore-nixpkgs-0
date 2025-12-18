From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] vmTools: add in 9 RHEL-adjacent distros, upgrade Debian/Ubuntu
Date: Thu, 18 Dec 2025 18:46:01 +0000
Message-ID: <471901.rc2632253266@nixpkgs.nixlore.dev>
In-Reply-To: <471901.r3594464583@nixpkgs.nixlore.dev>
References: <471901@nixpkgs.nixlore.dev> <471901.r3594464583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471901#discussion_r2632253266
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nix-in-debian.nix b/nix-in-debian.nix
> @@ -0,0 +1,110 @@
> +let

it is nice to see a real-ish example of using `runInLinuxImage` but this belongs in `doc/build-helpers/special/vm-tools.section.md` (if it can be made a bit more concise) or as a comment somewhere inside pkgs/build-support/vm.
