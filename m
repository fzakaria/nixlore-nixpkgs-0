From: "kylemanna" <kylemanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ouster-sdk: Init at 1.0.1
Date: Tue, 10 Nov 2026 09:29:36 +0000
Message-ID: <583516.rc4523198826@nixpkgs.nixlore.dev>
In-Reply-To: <583516.rc4517905318@nixpkgs.nixlore.dev>
References: <583516@nixpkgs.nixlore.dev> <583516.rc4517905318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583516#discussion_r4523198826
X-GitHub-Login: kylemanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/ouster-sdk/package.nix b/pkgs/by-name/ou/ouster-sdk/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    flatbuffers
> +    glfw
> +    libGL
> +    libpcap
> +    libpng
> +    # FIXME: Drop when default Boost has the ICL/libc++ 22 fix (1.92+).
> +    # https://github.com/boostorg/icl/pull/54
> +    (libtins.override (lib.optionalAttrs stdenv.hostPlatform.isDarwin { boost = boost192; }))

Done
