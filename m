From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio6: init at 6.0
Date: Mon, 06 Apr 2026 05:46:10 +0000
Message-ID: <503451.rc3038091198@nixpkgs.nixlore.dev>
In-Reply-To: <503451.patch.655e3354167d@nixpkgs.nixlore.dev>
References: <503451@nixpkgs.nixlore.dev> <503451.patch.655e3354167d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503451#discussion_r3038091198
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwig-studio6/package.nix b/pkgs/by-name/bi/bitwig-studio6/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +    longDescription = ''
> +      Bitwig Studio is a multi-platform music-creation system for
> +      production, performance and DJing, with a focus on flexible
> +      editing tools and a super-fast workflow.
> +    '';
> +    homepage = "https://www.bitwig.com/";
> +    license = lib.licenses.unfree;
> +    platforms = [ "x86_64-linux" ];

Could you please add `aarch64-darwin` support?  Don't worry about `x86_64-darwin`, since we are deprecating that soon.
