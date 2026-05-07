From: "ssnoer" <ssnoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.run-nvim: fix incorrect license
Date: Thu, 07 May 2026 15:30:51 +0000
Message-ID: <517720.rc3202674932@nixpkgs.nixlore.dev>
In-Reply-To: <517720.rc3202627758@nixpkgs.nixlore.dev>
References: <517720@nixpkgs.nixlore.dev> <517720.rc3202627758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517720#discussion_r3202674932
X-GitHub-Login: ssnoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -15551,7 +15551,7 @@ final: prev: {
>        hash = "sha256-MTxhhcD6lHLJCfwaivKF9reeUrMog/8I2kJarNWz5Kk=";
>      };
>      meta.homepage = "https://codeberg.org/ssnoer/run.nvim";
> -    meta.license = unfree;
> +    meta.license = getLicenseFromSpdxId "GPL-3.0-only";

Oh, I thought it would also be changed here, and that my vim-plugins-updater was broken. I've removed this change in the newest commit
