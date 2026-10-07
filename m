From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio: modernize, simplify, and remove unused dependency
Date: Wed, 07 Oct 2026 15:17:38 +0000
Message-ID: <571327.rc4208611758@nixpkgs.nixlore.dev>
In-Reply-To: <571327.patch.c72983ba1c29@nixpkgs.nixlore.dev>
References: <571327@nixpkgs.nixlore.dev> <571327.patch.c72983ba1c29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571327#discussion_r4208611758
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/default.nix b/pkgs/applications/radio/gnuradio/default.nix
> @@ -44,14 +44,9 @@
>    # Features available to override, the list of them is in featuresInfo. They
>    # are all turned on by default.
>    features ? { },
> -  # If one wishes to use a different src or name for a very custom build
> -  overrideSrc ? { },

Without this, overriding the source can become pretty clumsy due to the wrapping and unwrapped derivation. Correct me if I'm wrong.
