From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ee: init at 1.5.2
Date: Thu, 04 Sep 2025 10:06:17 +0000
Message-ID: <440047.rc2321514278@nixpkgs.nixlore.dev>
In-Reply-To: <440047.patch.d3410cf27e89@nixpkgs.nixlore.dev>
References: <440047@nixpkgs.nixlore.dev> <440047.patch.d3410cf27e89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440047#discussion_r2321514278
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ee/ee/package.nix b/pkgs/by-name/ee/ee/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "https://git.freebsd.org/src.git";
> +    tag = "release/14.3.0";
> +    outputHash = "sha256-nMhHXeoam9VtUuhhi0eoGZfcW9zZhpYQKVYbkAbfgc0=";
> +    rootDir = "contrib/ee";
> +  };
> +

please add nix-update-script
