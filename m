From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk3: fall back to packaged schemas for internal settings
Date: Thu, 03 Sep 2026 09:39:55 +0000
Message-ID: <507455.rc3923182055@nixpkgs.nixlore.dev>
In-Reply-To: <507455.patch.a2ebd8af7a0a@nixpkgs.nixlore.dev>
References: <507455@nixpkgs.nixlore.dev> <507455.patch.a2ebd8af7a0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507455#discussion_r3923182055
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtk3/package.nix b/pkgs/by-name/gt/gtk3/package.nix
> @@ -57,6 +57,8 @@
>    cups,
>    broadwaySupport ? true,
>    wayland-scanner,
> +  _experimental-update-script-combinators,

Note for other reviewers: This seems to be in line with other users of `makeHardcodeGsettingsPatch` currently - vendoring in the generated patch and exposing the patch generator and an experimental update script.
