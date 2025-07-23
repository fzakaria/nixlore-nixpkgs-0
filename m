From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustdress: init at 0.5.2
Date: Wed, 23 Jul 2025 01:59:14 +0000
Message-ID: <426511.rc2224152689@nixpkgs.nixlore.dev>
In-Reply-To: <426511.patch.191d8dfc8cc2@nixpkgs.nixlore.dev>
References: <426511@nixpkgs.nixlore.dev> <426511.patch.191d8dfc8cc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426511#discussion_r2224152689
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdress/package.nix b/pkgs/by-name/ru/rustdress/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-XEXvAAnktr7gfk3y8kLtrVmg0slx5wc4dCCWT2r+Wj0=";
> +  };
> +
> +  cargoHash = "sha256-COuHTjEy/VkfVd2/kjTKw1kiJI0XC72TEXaS8lVXsAQ=";
> +
> +  nativeBuildInputs = [
> +    cmake

What is this needed for?
