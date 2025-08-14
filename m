From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gtk{3,4}: get X11 out of the closure on Darwin
Date: Thu, 14 Aug 2025 21:08:36 +0000
Message-ID: <428426.rc2277726810@nixpkgs.nixlore.dev>
In-Reply-To: <428426.patch.c364e9dff157@nixpkgs.nixlore.dev>
References: <428426@nixpkgs.nixlore.dev> <428426.patch.c364e9dff157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428426#discussion_r2277726810
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix

Perhaps split the reorganisation out of `gtk4: make x11Support actually disable X11 dependencies` commit?
