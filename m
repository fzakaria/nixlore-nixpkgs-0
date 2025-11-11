From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrsc-launcher: init at 5.29.0
Date: Tue, 11 Nov 2025 23:50:09 +0000
Message-ID: <460098.rc2516211073@nixpkgs.nixlore.dev>
In-Reply-To: <460098.patch.8476942144c7@nixpkgs.nixlore.dev>
References: <460098@nixpkgs.nixlore.dev> <460098.patch.8476942144c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460098#discussion_r2516211073
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrsc-launcher/package.nix b/pkgs/by-name/op/openrsc-launcher/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    description = "OpenRSC is a free, open-source launcher for various Classic (2001-2004) RSC servers";
> +    homepage = "https://rsc.vet/";
> +    license = lib.licenses.agpl3Only;
> +    platforms = jdk17.meta.platforms;
> +    mainProgram = "openrsc";
> +  };
> +
> +  JAVA_TOOL_OPTIONS = "-Dfile.encoding=UTF8";

Move this above the `meta` section
