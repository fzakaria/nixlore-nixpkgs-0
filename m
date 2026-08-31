From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glabels-qt: 0-unstable-2025-12-03 -> 3.99-unstable-2026-05-24 (and add qrencode)
Date: Mon, 31 Aug 2026 20:06:23 +0000
Message-ID: <555360.rc3897945463@nixpkgs.nixlore.dev>
In-Reply-To: <555360.rc3897347783@nixpkgs.nixlore.dev>
References: <555360@nixpkgs.nixlore.dev> <555360.rc3897347783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555360#discussion_r3897945463
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glabels-qt/package.nix b/pkgs/by-name/gl/glabels-qt/package.nix
> @@ -21,6 +22,7 @@ stdenv.mkDerivation {
>      cmake

Yup, as you predicted, it would fail if that flag was set, so I've enabled that and `__structuredAttrs`, and reordered my commits a little, hope you can give it another review. <del>(oops, I just caught another commit that wasn't mine and now I don't know how to fix that aaaaa)</del>
