From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librespeed: init
Date: Mon, 06 Oct 2025 23:21:51 +0000
Message-ID: <448889.rc2408955041@nixpkgs.nixlore.dev>
In-Reply-To: <448889.rc2404769760@nixpkgs.nixlore.dev>
References: <448889@nixpkgs.nixlore.dev> <448889.rc2404769760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448889#discussion_r2408955041
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librespeed.nix b/nixos/modules/services/web-apps/librespeed.nix
> @@ -0,0 +1,452 @@
> [...]
> +          WorkingDirectory = "/var/cache/librespeed";
> +          RuntimeDirectory = "librespeed";
> +          RuntimeDirectoryPreserve = true;
> +          StateDirectory = "librespeed";
> +          CacheDirectory = "librespeed";
> +          SyslogIdentifier = "librespeed";
> +
> +          ReadOnlyPaths = [ cfg.package ];

I don't know, I probably missed that while cleaning up the other PR.
