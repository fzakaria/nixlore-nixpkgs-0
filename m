From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] nixos/mpd: apply RFC 42
Date: Mon, 17 Nov 2025 06:55:31 +0000
Message-ID: <456989.rc2532915709@nixpkgs.nixlore.dev>
In-Reply-To: <456989.rc2532331117@nixpkgs.nixlore.dev>
References: <456989@nixpkgs.nixlore.dev> <456989.rc2532331117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456989#discussion_r2532915709
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpd/package.nix b/pkgs/by-name/mp/mpd/package.nix

Thanks for commenting @nekowinston. I incorporated the `--replace-fail` changes in a new commit, but I'm not sure about the other changes. I didn't like how the `lib.meson*` changes are coupled to other logical changes to the expression, and I left my comments on your commit.
