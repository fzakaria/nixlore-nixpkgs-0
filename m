From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add shadow and shadowtools (local discrete-event network simulator)
Date: Mon, 20 Apr 2026 18:11:42 +0000
Message-ID: <511525.rc3112727630@nixpkgs.nixlore.dev>
In-Reply-To: <511525.patch.b6a68b2ae40a@nixpkgs.nixlore.dev>
References: <511525@nixpkgs.nixlore.dev> <511525.patch.b6a68b2ae40a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511525#discussion_r3112727630
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadow-network-simulator/package.nix b/pkgs/by-name/sh/shadow-network-simulator/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    description = "Discrete-event network simulator that runs real application code";
> +    homepage = "https://shadow.github.io/";
> +    changelog = "https://github.com/shadow/shadow/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.bsd3;
> +    mainProgram = "shadow";
> +    maintainers = with lib.maintainers; [ starius ];
> +    platforms = [ "x86_64-linux" ];
> +    sourceProvenance = [ lib.sourceTypes.fromSource ];

```suggestion

```
This is the default assumption, I don't think you need to include it here.
