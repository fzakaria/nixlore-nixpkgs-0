From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kdePackages: Frameworks 6.16 -> 6.17
Date: Sat, 09 Aug 2025 09:53:00 +0000
Message-ID: <432198.rc2264637757@nixpkgs.nixlore.dev>
In-Reply-To: <432198.patch.309af598bc05@nixpkgs.nixlore.dev>
References: <432198@nixpkgs.nixlore.dev> <432198.patch.309af598bc05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432198#discussion_r2264637757
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/frameworks/kservice/default.nix b/pkgs/kde/frameworks/kservice/default.nix
> @@ -2,10 +2,8 @@
>  mkKdeDerivation {
>    pname = "kservice";
>  
> -  # FIXME(later): upstream
> +  # FIXME(later): the whole sycoca situation is very bad

That's not that descriptive tbh.
