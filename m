From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lizzieyzy: init at 2.5.3
Date: Thu, 09 Jul 2026 16:41:04 +0000
Message-ID: <537115.rc3553292939@nixpkgs.nixlore.dev>
In-Reply-To: <537115.rc3551812182@nixpkgs.nixlore.dev>
References: <537115@nixpkgs.nixlore.dev> <537115.rc3551812182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537115#discussion_r3553292939
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lizzieyzy/package.nix b/pkgs/by-name/li/lizzieyzy/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "yzyray";
> +    repo = "lizzieyzy";
> +    tag = "${finalAttrs.version}";
> +    hash = "sha256-CVRJww1wNO9Ofpq7tu1SpcNL0c4WryhbMeLr2vH6IjQ=";
> +  };
> +
> +  mvnHash = "sha256-Lc6JO0c8QCQVjWxNFydyi16JHVnq35B1XGuJ+Qlb3Ck=";

I assume this is from changes in the version of packages between when I originally made this PR and now?  This has been adjusted.
