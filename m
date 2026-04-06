From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio6: init at 6.0
Date: Mon, 06 Apr 2026 08:05:23 +0000
Message-ID: <503451.rc3038501733@nixpkgs.nixlore.dev>
In-Reply-To: <503451.patch.655e3354167d@nixpkgs.nixlore.dev>
References: <503451@nixpkgs.nixlore.dev> <503451.patch.655e3354167d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503451#discussion_r3038501733
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwig-studio6/package.nix b/pkgs/by-name/bi/bitwig-studio6/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +      Bitwig Studio is a multi-platform music-creation system for
> +      production, performance and DJing, with a focus on flexible
> +      editing tools and a super-fast workflow.
> +    '';
> +    homepage = "https://www.bitwig.com/";
> +    license = lib.licenses.unfree;
> +    platforms = [
> +      "aarch64-darwin"

Something about this is off.  I think you need a custom `installPhase` for Darwin. 

Some examples:

- https://github.com/yzhou216/nixpkgs/blob/critiq-init/pkgs/by-name/cr/critiq/package.nix

- https://github.com/yzhou216/nixpkgs/blob/wizql-init/pkgs/by-name/wi/wizql/package.nix
