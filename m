From: "eleinah" <eleinah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio6: init at 6.0
Date: Mon, 06 Apr 2026 08:15:14 +0000
Message-ID: <503451.rc3038532183@nixpkgs.nixlore.dev>
In-Reply-To: <503451.rc3038501733@nixpkgs.nixlore.dev>
References: <503451@nixpkgs.nixlore.dev> <503451.rc3038501733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503451#discussion_r3038532183
X-GitHub-Login: eleinah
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

I was thinking that as well, especially since they have a different installer for `aarch64-darwin`. I'll look more into this tomorrow - do you have any tips for building and testing? I don't have any systems on that architecture.
