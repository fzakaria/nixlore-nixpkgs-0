From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opensaml-cpp: 3.0.1 -> 3.3.1, shibboleth-sp: 3.0.4.1 -> 3.5.1, adopt
Date: Fri, 07 Nov 2025 18:13:00 +0000
Message-ID: <458110.rc2504875811@nixpkgs.nixlore.dev>
In-Reply-To: <458110.patch.50d40f7b820f@nixpkgs.nixlore.dev>
References: <458110@nixpkgs.nixlore.dev> <458110.patch.50d40f7b820f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458110#discussion_r2504875811
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shibboleth-sp/fix-boost-detection.patch b/pkgs/by-name/sh/shibboleth-sp/fix-boost-detection.patch
> @@ -0,0 +1,14 @@
> +--- a/m4/boost.m4
> ++++ b/m4/boost.m4
> +@@ -203,6 +203,11 @@
> +       fi
> +     done
> +     done
> ++
> ++if test "x$boost" != x && test x"$boost_cv_inc_path" = xno ; then

same here
