From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picgo: init at 2.5.0
Date: Mon, 09 Feb 2026 08:08:01 +0000
Message-ID: <488581.rc2781192049@nixpkgs.nixlore.dev>
In-Reply-To: <488581.patch.96fcf34d36ad@nixpkgs.nixlore.dev>
References: <488581@nixpkgs.nixlore.dev> <488581.patch.96fcf34d36ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488581#discussion_r2781192049
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picgo/package.nix b/pkgs/by-name/pi/picgo/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +  meta = {
> +    description = "Simple tool for uploading pictures";
> +    longDescription = ''
> +      PicGo is a simple & beautiful tool for uploading pictures built by `electron-vue`.
> +      It supports uploading images to various cloud storage services and clipboard management.
> +      The application features a plugin system for extending functionality.
> +    '';
> +    icon = "picgo";

This isn't a valid attribute.
