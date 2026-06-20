From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gst_all_1.gst-*: 1.26.11 -> 1.28.4
Date: Sat, 20 Jun 2026 12:30:05 +0000
Message-ID: <514056.rc3446301041@nixpkgs.nixlore.dev>
In-Reply-To: <514056.patch.59c13e1be6d4@nixpkgs.nixlore.dev>
References: <514056@nixpkgs.nixlore.dev> <514056.patch.59c13e1be6d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514056#discussion_r3446301041
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
> @@ -326,6 +333,10 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.mesonEnable "webrtcdsp" webrtcAudioProcessingSupport)
>      (lib.mesonEnable "isac" webrtcAudioProcessingSupport)
>    ]
> +  ++ lib.mapAttrsToList lib.mesonEnable {

**[non-blocking, style comment]** We could do that for all existing options, but ig that is mostly unnecessary churn at this point in time.
