From: "jthulhu" <jthulhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plyx: init at 0.2.2
Date: Sat, 18 Jul 2026 13:44:31 +0000
Message-ID: <542872.rc3608468760@nixpkgs.nixlore.dev>
In-Reply-To: <542872.rc3604703904@nixpkgs.nixlore.dev>
References: <542872@nixpkgs.nixlore.dev> <542872.rc3604703904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542872#discussion_r3608468760
X-GitHub-Login: jthulhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plyx/package.nix b/pkgs/by-name/pl/plyx/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "plyx";
> +  version = "0.2.2";
> +  src = fetchFromGitHub {
> +    owner = "TheRedDeveloper";
> +    repo = "plyx";
> +    rev = "04d53da83294d91550929628eeb547b8722dab8a";

I've added upstream to tag their commits, and they have done so, so I'll simply replace this with something that fetches the tag.
