From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k0s: init at 1.35.2+k0s.0
Date: Tue, 13 Jan 2026 12:54:40 +0000
Message-ID: <479140.rc2686298396@nixpkgs.nixlore.dev>
In-Reply-To: <479140.rc2686246701@nixpkgs.nixlore.dev>
References: <479140@nixpkgs.nixlore.dev> <479140.rc2686246701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479140#discussion_r2686298396
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/k0/k0s/package.nix b/pkgs/by-name/k0/k0s/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    command = "k0s version";
> +    version = "v${version}";
> +  };
> +
> +  meta = {
> +    description = "k0s - The Zero Friction Kubernetes";
> +    homepage = "https://github.com/k0sproject/k0s";
> +    changelog = "https://github.com/k0sproject/k0s/blob/v${version}/changelog.md";

Ah oups. I removed the changelog attribute ^^
