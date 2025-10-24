From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] darwin.apple-source-releases: 15.2 -> 15.6
Date: Fri, 24 Oct 2025 00:56:48 +0000
Message-ID: <454402.rc2458209027@nixpkgs.nixlore.dev>
In-Reply-To: <454402.rc2455713094@nixpkgs.nixlore.dev>
References: <454402@nixpkgs.nixlore.dev> <454402.rc2455713094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454402#discussion_r2458209027
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/libresolv/meson.build.in b/pkgs/os-specific/darwin/apple-source-releases/libresolv/meson.build.in
> @@ -4,9 +4,8 @@
>  # Project settings
>  project('libresolv', 'c', version : '@version@')
>  add_project_arguments(
> -    '-DCOMMON_DIGEST_FOR_RFC_1321', # To enable legacy `MD5` APIs in CommonCrypto.
> -    # This is not defined automatically by Clang. Not having them defined causes compilation failures.

I dropped this because it’s an unnecessary change. The previous code was functionally equivalent but sorted differently.
