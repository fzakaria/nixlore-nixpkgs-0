From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picgo: init at 2.5.0
Date: Mon, 09 Feb 2026 05:27:42 +0000
Message-ID: <488581.rc2780673387@nixpkgs.nixlore.dev>
In-Reply-To: <488581.patch.96fcf34d36ad@nixpkgs.nixlore.dev>
References: <488581@nixpkgs.nixlore.dev> <488581.patch.96fcf34d36ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488581#discussion_r2780673387
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picgo/package.nix b/pkgs/by-name/pi/picgo/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +  meta = with lib; {
> +    description = "A simple & beautiful tool for pictures uploading built by electron-vue";
> +    longDescription = ''
> +      PicGo is a simple & beautiful tool for pictures uploading built by electron-vue.
> +      It supports uploading images to various cloud storage services and clipboard management.
> +      The application features a plugin system for extending functionality.
> +    '';
> +    homepage = "https://github.com/Molunerfinn/PicGo";

```suggestion
    homepage = "https://picgo.app";
    downloadPage = "https://github.com/Molunerfinn/PicGo/releases";
    changelog = "https://github.com/Molunerfinn/PicGo/blob/v${version}/CHANGELOG.md";
```
