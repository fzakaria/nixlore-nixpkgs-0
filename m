From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plyx: init at 0.2.2
Date: Fri, 17 Jul 2026 16:36:08 +0000
Message-ID: <542872.rc3604703904@nixpkgs.nixlore.dev>
In-Reply-To: <542872.patch.17c2c5765c5c@nixpkgs.nixlore.dev>
References: <542872@nixpkgs.nixlore.dev> <542872.patch.17c2c5765c5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542872#discussion_r3604703904
X-GitHub-Login: sikmir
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

```suggestion
    rev = "04d53da83294d91550929628eeb547b8722dab8a"; # no tags
```
