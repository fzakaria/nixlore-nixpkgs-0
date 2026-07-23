From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkward: init at 0.8.3
Date: Thu, 23 Jul 2026 13:26:44 +0000
Message-ID: <544035.rc3638449544@nixpkgs.nixlore.dev>
In-Reply-To: <544035.patch.89865e0e3111@nixpkgs.nixlore.dev>
References: <544035@nixpkgs.nixlore.dev> <544035.patch.89865e0e3111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544035#discussion_r3638449544
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rk/rkward/package.nix b/pkgs/by-name/rk/rkward/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +  ];
> +
> +  qtWrapperArgs = [
> +    "--prefix PATH : ${lib.makeBinPath [ pandoc ]}"
> +    # Also missing KBibTeX as runtime dep, but it's deprecated in NixOS
> +  ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
Please prefix things with lib.
