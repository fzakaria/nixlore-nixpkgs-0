From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntpsec: init at 1.2.5
Date: Tue, 15 Sep 2026 20:32:33 +0000
Message-ID: <563253.rc4019944397@nixpkgs.nixlore.dev>
In-Reply-To: <563253.patch.a872dc50200d@nixpkgs.nixlore.dev>
References: <563253@nixpkgs.nixlore.dev> <563253.patch.a872dc50200d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563253#discussion_r4019944397
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntpsec/package.nix b/pkgs/by-name/nt/ntpsec/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    homepage = "https://www.ntpsec.org/";
> +    downloadPage = "https://ftp.ntpsec.org/pub/releases/";
> +    changelog = "https://gitlab.com/NTPsec/ntpsec/-/blob/NTPsec_${
> +      lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version
> +    }/NEWS.adoc";
> +    license = with lib.licenses; [
> +      bsd2
> +      ncsa

where did you see this?

https://gitlab.com/NTPsec/ntpsec/-/tree/master/LICENSES?ref_type=heads
