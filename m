From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpaste: Configure update script
Date: Fri, 25 Sep 2026 19:01:56 +0000
Message-ID: <563510.rc4107745456@nixpkgs.nixlore.dev>
In-Reply-To: <563510.rc4107175204@nixpkgs.nixlore.dev>
References: <563510@nixpkgs.nixlore.dev> <563510.rc4107175204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563510#discussion_r4107745456
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpaste/package.nix b/pkgs/by-name/gp/gpaste/package.nix

I have no idea about the Gpaste code itself (and it seems to be exploding with LLM stuff), I just wanted [a version which supports clearing secrets from the clipboard after a timeout](https://github.com/Keruspe/GPaste/blob/65d2b50ed3d530a5101b1cb96958da17044a4f61/NEWS#L39). I've pared down this PR to just set the update script.
