From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add shadow and shadowtools (local discrete-event network simulator)
Date: Sun, 03 May 2026 02:15:37 +0000
Message-ID: <511525.rc3177502070@nixpkgs.nixlore.dev>
In-Reply-To: <511525.rc3112729273@nixpkgs.nixlore.dev>
References: <511525@nixpkgs.nixlore.dev> <511525.rc3112729273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511525#discussion_r3177502070
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadowtools/package.nix b/pkgs/by-name/sh/shadowtools/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    description = "Python tools for the Shadow network simulator";
> +    homepage = "https://shadow.github.io/";
> +    changelog = "https://github.com/shadow/shadow/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.bsd3;
> +    mainProgram = "shadow-exec";
> +    maintainers = with lib.maintainers; [ starius ];
> +    platforms = [ "x86_64-linux" ];
> +    sourceProvenance = [ lib.sourceTypes.fromSource ];

Fixed
