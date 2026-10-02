From: "scd31" <scd31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kibot: init at 1.9.1
Date: Fri, 02 Oct 2026 13:22:09 +0000
Message-ID: <569413.rc4166102213@nixpkgs.nixlore.dev>
In-Reply-To: <569413.rc4166046699@nixpkgs.nixlore.dev>
References: <569413@nixpkgs.nixlore.dev> <569413.rc4166046699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569413#discussion_r4166102213
X-GitHub-Login: scd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blender/wrapper.nix b/pkgs/by-name/bl/blender/wrapper.nix

This is legitimately useful when using kibot in a derivation because it can make sense to override blender (e.g. to add supporting packages) and it doesn't work properly without this change
