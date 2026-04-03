From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-lib: use structuredAttrs instead of passAsFile for makeUnit
Date: Fri, 03 Apr 2026 16:36:19 +0000
Message-ID: <498934.rc3033514361@nixpkgs.nixlore.dev>
In-Reply-To: <498934.patch.fc513d020b35@nixpkgs.nixlore.dev>
References: <498934@nixpkgs.nixlore.dev> <498934.patch.fc513d020b35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498934#discussion_r3033514361
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
> @@ -80,12 +80,12 @@ rec {
>            # passAsFile are ignored by nix, resulting in no file being created,

This still mentions passAsFile behaviour.
