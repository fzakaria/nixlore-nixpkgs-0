From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec-notification-http: init at 1.7.0
Date: Thu, 25 Sep 2025 07:45:08 +0000
Message-ID: <445639.rc2378078960@nixpkgs.nixlore.dev>
In-Reply-To: <445639.patch.4ec337ab0204@nixpkgs.nixlore.dev>
References: <445639@nixpkgs.nixlore.dev> <445639.patch.4ec337ab0204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445639#discussion_r2378078960
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crowdsec-notification-http/package.nix b/pkgs/by-name/cr/crowdsec-notification-http/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    repo = "crowdsec";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-/NTlj0kYCOMxShfoKdmouJTiookDjccUj5HFHLPn5HI=";
> +  };
> +
> +  vendorHash = "sha256-7587ezh/9C69UzzQGq3DVGBzNEvTzho/zhRlG6g6tkk=";
> +
> +  buildPhase = ''

add pre/postBuild
