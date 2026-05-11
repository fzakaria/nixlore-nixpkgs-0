From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: migrate to by-name
Date: Mon, 11 May 2026 20:05:02 +0000
Message-ID: <517544.rc3221795422@nixpkgs.nixlore.dev>
In-Reply-To: <517544@nixpkgs.nixlore.dev>
References: <517544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517544#discussion_r3221795422
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dd/ddcui/package.nix b/pkgs/by-name/dd/ddcui/package.nix
> @@ -4,20 +4,18 @@
> [...]
>    pname = "ddcui";
>    version = "0.6.0";
>  
>    src = fetchFromGitHub {
>      owner = "rockowitz";
>      repo = "ddcui";
> -    rev = "v${version}";
> +    rev = "v${finalAttrs.version}";

can be `tag`
