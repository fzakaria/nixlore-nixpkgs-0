From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gst_all_1.gst-plugins-bad: refactor mesonFlags and add support for additional plugins
Date: Mon, 17 Aug 2026 09:44:50 +0000
Message-ID: <551844.rc3795317739@nixpkgs.nixlore.dev>
In-Reply-To: <551844.patch.39b1037bd121@nixpkgs.nixlore.dev>
References: <551844@nixpkgs.nixlore.dev> <551844.patch.39b1037bd121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551844#discussion_r3795317739
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
> @@ -113,6 +113,12 @@
>    gst-plugins-bad,
>    apple-sdk_gstreamer,
>    libexif,
> +  # disabled by default for now to reduce closure size
> +  vulkanSupport ? false && stdenv.hostPlatform.isLinux,

It may make sense to credit @Snektron as co-author of the vulkan commit here, even if you two arrived at essentially the same commit independently (somewhat hard to tell). Doesn't hurt anyone, 

Will take a closer look at the other things here in a bit. At a first glance, there is also a bunch of other stuff going on in this PR, not all things i agree  with.
