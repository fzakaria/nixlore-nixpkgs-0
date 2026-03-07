From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Sat, 07 Mar 2026 10:46:56 +0000
Message-ID: <497465.rc2899506789@nixpkgs.nixlore.dev>
In-Reply-To: <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r2899506789
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +  meta = {
> +    description = "Minimal web GUI for coding agents";
> +    homepage = "https://github.com/pingdotgg/t3code";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ imalison ];
> +    mainProgram = "t3code";
> +    platforms = lib.platforms.linux;
> +    sourceProvenance = with lib.sourceTypes; [ fromSource ];

AFAIK this is the default? But it depends on the builder you're using so idk
