From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] proton-pass-cli: init at 1.3.2
Date: Thu, 01 Jan 2026 01:13:34 +0000
Message-ID: <475464.rc2656022295@nixpkgs.nixlore.dev>
In-Reply-To: <475464.patch.890d0d41e769@nixpkgs.nixlore.dev>
References: <475464@nixpkgs.nixlore.dev> <475464.patch.890d0d41e769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475464#discussion_r2656022295
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-pass-cli/update.sh b/pkgs/by-name/pr/proton-pass-cli/update.sh
> @@ -0,0 +1,7 @@
> +#!/usr/bin/env nix-shell

This can be written to the nix file using writeShellScriptBin.
