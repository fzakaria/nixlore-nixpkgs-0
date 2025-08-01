From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inngest: init at 1.11.2
Date: Fri, 01 Aug 2025 11:56:49 +0000
Message-ID: <430097.rc2247794931@nixpkgs.nixlore.dev>
In-Reply-To: <430097.r3078941645@nixpkgs.nixlore.dev>
References: <430097@nixpkgs.nixlore.dev> <430097.r3078941645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430097#discussion_r2247794931
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/inngest/default.nix b/pkgs/development/tools/misc/inngest/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "The developer platform for easily building reliable workflows";
> +    homepage = "https://www.inngest.com/";
> +    license = licenses.sspl;
> +    maintainers = with maintainers; [ ];

The maintainers list is empty. Consider adding yourself or another appropriate maintainer to ensure the package receives proper maintenance and updates.
```suggestion
    maintainers = with maintainers; [ yourname ];
```
