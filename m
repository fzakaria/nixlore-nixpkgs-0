From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.mpv-cheatsheet-ng: init at 0.1.0
Date: Sat, 14 Feb 2026 16:33:12 +0000
Message-ID: <490264.rc2807661069@nixpkgs.nixlore.dev>
In-Reply-To: <490264.rc2806601025@nixpkgs.nixlore.dev>
References: <490264@nixpkgs.nixlore.dev> <490264.rc2806601025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490264#discussion_r2807661069
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpv/scripts/mpv-cheatsheet-ng.nix b/pkgs/by-name/mp/mpv/scripts/mpv-cheatsheet-ng.nix

I understand, I just don't have much motivation to remove `with lib` inside `meta` (which is pretty constrained, as opposed to e.g: file-wide `with lib`).
