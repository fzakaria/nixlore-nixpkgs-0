From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udp2raw: fix runtime error
Date: Sun, 29 Nov 2026 11:30:38 +0000
Message-ID: <583005.rc4731194420@nixpkgs.nixlore.dev>
In-Reply-To: <583005.patch.1ebca8ecbbcb@nixpkgs.nixlore.dev>
References: <583005@nixpkgs.nixlore.dev> <583005.patch.1ebca8ecbbcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583005#discussion_r4731194420
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udp2raw/package.nix b/pkgs/by-name/ud/udp2raw/package.nix

https://github.com/wangyu-/udp2raw/blob/4208db6e27c46f3ccec8b98722af7ec23bc62e73/makefile#L37

Please substitute `-static` out.
