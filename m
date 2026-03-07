From: "eprovst" <eprovst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multiviewer-for-f1: fix updateScript
Date: Sat, 07 Mar 2026 01:12:55 +0000
Message-ID: <497406.rc2898596614@nixpkgs.nixlore.dev>
In-Reply-To: <497406.rc2898539514@nixpkgs.nixlore.dev>
References: <497406@nixpkgs.nixlore.dev> <497406.rc2898539514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497406#discussion_r2898596614
X-GitHub-Login: eprovst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multiviewer-for-f1/package.nix b/pkgs/by-name/mu/multiviewer-for-f1/package.nix

`${__curPos.file}` should work, see [this example from Wine](https://github.com/rhendric/nixpkgs/blob/master/pkgs/applications/emulators/wine/sources.nix#L64)
