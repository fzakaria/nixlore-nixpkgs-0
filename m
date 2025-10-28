From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shrinkray: init at 25.9.1-unstable-2025-09-11
Date: Tue, 28 Oct 2025 23:09:24 +0000
Message-ID: <455077.rc2471294955@nixpkgs.nixlore.dev>
In-Reply-To: <455077.rc2469373703@nixpkgs.nixlore.dev>
References: <455077@nixpkgs.nixlore.dev> <455077.rc2469373703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455077#discussion_r2471294955
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shrinkray/package.nix b/pkgs/by-name/sh/shrinkray/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    libcst
> +    exceptiongroup
> +    binaryornot
> +  ];
> +  checkInputs = with python3.pkgs; [
> +    hypothesis
> +    hypothesmith
> +    black

I understand, but this usage of Black is unusual; it’s not formatting the code of shrinkray, but rather canonicalizing the output of test case reduction. But okay, I’ve added a patch to remove it.
