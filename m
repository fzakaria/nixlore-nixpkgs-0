From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] statime: init at 0.4.0
Date: Fri, 24 Jul 2026 19:42:33 +0000
Message-ID: <543624.rc3647741108@nixpkgs.nixlore.dev>
In-Reply-To: <543624.rc3647732803@nixpkgs.nixlore.dev>
References: <543624@nixpkgs.nixlore.dev> <543624.rc3647732803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543624#discussion_r3647741108
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/statime/package.nix b/pkgs/by-name/st/statime/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  meta = {
> +    description = "Implementation of the Precision Time Protocol (PTP) in Rust";
> +    homepage = "https://github.com/pendulum-project/statime";
> +    changelog = "https://github.com/pendulum-project/statime/blob/${finalAttrs.src.tag}/CHANGELOG.md";
> +    license = with lib.licenses; [
> +      asl20
> +      mit
> +    ];

formatting is formatting, sadly..
fix asap
