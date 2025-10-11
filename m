From: "Kaweees" <Kaweees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zenoh-plugin-dds: init at 1.4.0
Date: Sat, 11 Oct 2025 03:57:47 +0000
Message-ID: <450850.rc2422454969@nixpkgs.nixlore.dev>
In-Reply-To: <450850.rc2422442082@nixpkgs.nixlore.dev>
References: <450850@nixpkgs.nixlore.dev> <450850.rc2422442082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450850#discussion_r2422454969
X-GitHub-Login: Kaweees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zenoh-plugin-dds/package.nix b/pkgs/by-name/ze/zenoh-plugin-dds/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cmake
> +    rustPlatform.bindgenHook
> +  ];
> +
> +  # Some test time out
> +  doCheck = false;

Good idea, implemented
