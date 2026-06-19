From: "mbarneyjr" <mbarneyjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-iam-language-server: init at 0.0.38
Date: Fri, 19 Jun 2026 12:50:55 +0000
Message-ID: <530479.rc3442579933@nixpkgs.nixlore.dev>
In-Reply-To: <530479.rc3442289090@nixpkgs.nixlore.dev>
References: <530479@nixpkgs.nixlore.dev> <530479.rc3442289090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530479#discussion_r3442579933
X-GitHub-Login: mbarneyjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-iam-language-server/package.nix b/pkgs/by-name/aw/aws-iam-language-server/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +      "x86_64-linux"
> +      "aarch64-linux"
> +      "x86_64-darwin"
> +      "aarch64-darwin"
> +    ];
> +    sourceProvenance = with lib.sourceTypes; [
> +      fromSource
> +    ];

Gotcha, that's much cleaner, thank you!
