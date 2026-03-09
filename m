From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noctalia-shell: 4.5.0 -> 4.6.7, noctalia-qs: init at 0.0.9
Date: Mon, 09 Mar 2026 23:12:33 +0000
Message-ID: <495434.rc2908414813@nixpkgs.nixlore.dev>
In-Reply-To: <495434.patch.1c5d82dd3276@nixpkgs.nixlore.dev>
References: <495434@nixpkgs.nixlore.dev> <495434.patch.1c5d82dd3276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495434#discussion_r2908414813
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia-qs/package.nix b/pkgs/by-name/no/noctalia-qs/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/noctalia-dev/noctalia-qs";
> +    description = "Flexbile QtQuick based desktop shell toolkit";
> +    license = licenses.lgpl3Only;
> +    platforms = platforms.linux;

```suggestion
  meta = {
    homepage = "https://github.com/noctalia-dev/noctalia-qs";
    description = "Flexbile QtQuick based desktop shell toolkit";
    license = lib.licenses.lgpl3Only;
    platforms = lib.platforms.linux;
```
