From: "twz123" <twz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k0s: init at 1.35.2+k0s.0
Date: Tue, 13 Jan 2026 12:39:33 +0000
Message-ID: <479140.rc2686246701@nixpkgs.nixlore.dev>
In-Reply-To: <479140.patch.1eef3b288da2@nixpkgs.nixlore.dev>
References: <479140@nixpkgs.nixlore.dev> <479140.patch.1eef3b288da2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479140#discussion_r2686246701
X-GitHub-Login: twz123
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

We don't have a dedicated changelog file, sorry 🙈
