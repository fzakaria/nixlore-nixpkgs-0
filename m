From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smithy-language-server: init at 0.9.0
Date: Sun, 21 Jun 2026 16:22:11 +0000
Message-ID: <523679.rc3448717367@nixpkgs.nixlore.dev>
In-Reply-To: <523679.rc3448497783@nixpkgs.nixlore.dev>
References: <523679@nixpkgs.nixlore.dev> <523679.rc3448497783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523679#discussion_r3448717367
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smithy-language-server/package.nix b/pkgs/by-name/sm/smithy-language-server/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    modules = [
> +      "java.logging"
> +      "java.naming"
> +      "java.xml"
> +      "jdk.crypto.ec"
> +    ];
> +    jdk = jre_headless;
> +  };

Oh dear. That needs to be removed from the manual. If it still works with the non-overriden `jre`, we can avoid an override here.
