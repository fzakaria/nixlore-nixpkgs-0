From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gst_all_1.gst-*: 1.26.11 -> 1.28.4
Date: Tue, 23 Jun 2026 19:19:11 +0000
Message-ID: <514056.rc3462327583@nixpkgs.nixlore.dev>
In-Reply-To: <514056.rc3446544275@nixpkgs.nixlore.dev>
References: <514056@nixpkgs.nixlore.dev> <514056.rc3446544275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514056#discussion_r3462327583
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
> @@ -21,7 +21,7 @@
>  
>  buildPythonPackage rec {
>    pname = "gst-python";
> -  version = "1.26.11";
> +  version = "1.28.4";

Thanks a lot for the fix. Out of curiosity, how did you effectively bisect this commit? My intuition would be to locally clone the GStreamer repo, do the bisect there and override the source in the Nix package, but I'm wondering if there's a simpler way.
