From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proc-cli: init at 2.4.0
Date: Fri, 13 Nov 2026 07:32:26 +0000
Message-ID: <581248.rc4560797421@nixpkgs.nixlore.dev>
In-Reply-To: <581248.rc4434392498@nixpkgs.nixlore.dev>
References: <581248@nixpkgs.nixlore.dev> <581248.rc4434392498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581248#discussion_r4560797421
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proc-cli/package.nix b/pkgs/by-name/pr/proc-cli/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  meta = {
> +    description = "Semantic CLI tool for process management. Target by port, PID, name or path";
> +    homepage = "https://proc-cli.com";
> +    changelog = "https://github.com/yazeed/proc-cli/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    license = lib.licenses.mit;
> +    mainProgram = "proc";
> +    maintainers = with lib.maintainers; [ yazeed ];
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

i see
