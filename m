From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freelens: init at 1.5.3
Date: Thu, 18 Sep 2025 21:11:25 +0000
Message-ID: <444099.rc2361210408@nixpkgs.nixlore.dev>
In-Reply-To: <444099.patch.781fdd547b6a@nixpkgs.nixlore.dev>
References: <444099@nixpkgs.nixlore.dev> <444099.patch.781fdd547b6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444099#discussion_r2361210408
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freelens/package.nix b/pkgs/by-name/fr/freelens/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    description = "Freelens is a free and open-source user interface designed for managing Kubernetes clusters.";
> +    homepage = "https://freelensapp.github.io/";
> +    changelog = "https://github.com/freelensapp/freelens/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    mainProgram = "freelens";
> +    maintainers = with lib.maintainers; [ vitorpavani ];
> +    platforms = [ "x86_64-linux" ];
> +

Nitpick and not blocking at all, the new line

```suggestion
```
