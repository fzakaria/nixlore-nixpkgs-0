From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: 1.9.0 -> 1.9.1
Date: Sat, 12 Sep 2026 16:28:07 +0000
Message-ID: <562613.rc3996842024@nixpkgs.nixlore.dev>
In-Reply-To: <562613.rc3996670149@nixpkgs.nixlore.dev>
References: <562613@nixpkgs.nixlore.dev> <562613.rc3996670149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562613#discussion_r3996842024
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-tuwunel/package.nix b/pkgs/by-name/ma/matrix-tuwunel/package.nix
> @@ -11,9 +11,6 @@
>    nix-update-script,
>    testers,
>    matrix-tuwunel,
> -  # upstream tuwunel enables jemalloc by default, so we follow suit

That makes sense.

Could we keep just the `enableJemalloc ? true` line even if it doesn't do anything, please?  I'd like to backport this to 26.05 and I'd also like to avoid breaking people's configs in case anyone was overriding `enableJemalloc`.
