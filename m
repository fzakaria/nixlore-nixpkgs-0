From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Mon, 12 Oct 2026 09:56:09 +0000
Message-ID: <569770.rc4246720247@nixpkgs.nixlore.dev>
In-Reply-To: <569770.r5488519608@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev> <569770.r5488519608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#discussion_r4246720247
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode2/package.nix b/pkgs/by-name/op/opencode2/package.nix
> @@ -0,0 +1,239 @@
> [...]
> +    sourceProvenance = with lib.sourceTypes; [ fromSource ];
> +    platforms = [
> +      "aarch64-linux"
> +      "x86_64-linux"
> +      "aarch64-darwin"
> +    ];
> +    mainProgram = "opencode2";
> +    priority = 6;

Can you add a comment here. Why we add this and when we can remove this.
