From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] durdraw: init at 0.30.1
Date: Tue, 06 Oct 2026 19:22:24 +0000
Message-ID: <566366.rc4199542944@nixpkgs.nixlore.dev>
In-Reply-To: <566366.rc4197680888@nixpkgs.nixlore.dev>
References: <566366@nixpkgs.nixlore.dev> <566366.rc4197680888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566366#discussion_r4199542944
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/durdraw/package.nix b/pkgs/by-name/du/durdraw/package.nix
> @@ -0,0 +1,64 @@
> +{
> +  lib,

Yeah np. You should keep in pillow, but make it a non optional dependency
Like so
```
dependencies = with python3Packages; [ pillow ]
```
