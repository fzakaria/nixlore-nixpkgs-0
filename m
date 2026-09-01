From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1: specify CPE identifier where applicable
Date: Tue, 01 Sep 2026 10:57:56 +0000
Message-ID: <558401.rc3903401428@nixpkgs.nixlore.dev>
In-Reply-To: <558401@nixpkgs.nixlore.dev>
References: <558401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558401#discussion_r3903401428
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/default.nix b/pkgs/development/libraries/gstreamer/default.nix
> @@ -7,6 +7,24 @@
>    ipu6epmtl-camera-hal,
>  }:
>  
> +let
> +  # From around version 1.12.0 on, there is a single CPE identifier for all of GStreamer.
> +  # FIXME: Should gst-plugins-rs follow the main GStreamer versioning or its own deviating version?

`gst-plugins-rs` is its own repository, with its own releases. I believe it should have its own CPE identifier, but i am not overly familiar with CPE/pURL.
