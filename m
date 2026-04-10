From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phira{,-unwrapped,-free}: 0.6.7 -> 0.7.1
Date: Fri, 10 Apr 2026 20:47:26 +0000
Message-ID: <508081.rc3066672808@nixpkgs.nixlore.dev>
In-Reply-To: <508081.patch.77b09bf23ae3@nixpkgs.nixlore.dev>
References: <508081@nixpkgs.nixlore.dev> <508081.patch.77b09bf23ae3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508081#discussion_r3066672808
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phira-unwrapped/ffmpeg.patch b/pkgs/by-name/ph/phira-unwrapped/ffmpeg.patch
> @@ -72,11 +75,11 @@ index 8218ef3..a2c7f6a 100644
>  -    pub fn swr_alloc_set_opts(
>  -        s: *mut SwrContext,
>  +    pub fn swr_alloc_set_opts2(
> -+        ps: *mut *mut SwrContext,

what's up with the name change? was the prior patch erroneous?
