From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] okular: add mobile version
Date: Sun, 18 Oct 2026 11:33:01 +0000
Message-ID: <575303.rc4306853037@nixpkgs.nixlore.dev>
In-Reply-To: <575303.rc4306655446@nixpkgs.nixlore.dev>
References: <575303@nixpkgs.nixlore.dev> <575303.rc4306655446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575303#discussion_r4306853037
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/okular/default.nix b/pkgs/kde/gear/okular/default.nix
> @@ -30,7 +40,20 @@ mkKdeDerivation {
>      djvulibre
>      ebook_tools
>      discount
> +
> +    # Needed at runtime by the mobile UI
> +    kirigami-addons

Likely yes, it contains `locale` there which is probably needed for kirigami translations. Anyway, it's what current wrap hook does.
