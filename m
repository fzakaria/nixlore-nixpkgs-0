From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kibot: init at 1.8.5
Date: Mon, 18 May 2026 21:09:16 +0000
Message-ID: <505852.rc3262164616@nixpkgs.nixlore.dev>
In-Reply-To: <505852.patch.381c2d9d1fc0@nixpkgs.nixlore.dev>
References: <505852@nixpkgs.nixlore.dev> <505852.patch.381c2d9d1fc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505852#discussion_r3262164616
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kiauto/default.nix b/pkgs/development/python-modules/kiauto/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  pname = "kiauto";
> +  version = "2.3.5";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "INTI-CMNB";
> +    repo = "KiAuto";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
