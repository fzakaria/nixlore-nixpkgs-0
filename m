From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suitesparsePackages: init at 7.12.1
Date: Mon, 02 Feb 2026 19:35:28 +0000
Message-ID: <486083.rc2755897054@nixpkgs.nixlore.dev>
In-Reply-To: <486083@nixpkgs.nixlore.dev>
References: <486083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486083#discussion_r2755897054
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/suitesparse/mk-suitesparse-derivation.nix b/pkgs/development/libraries/science/math/suitesparse/mk-suitesparse-derivation.nix

I am not sure if we need addDriverRunpath, just following what most cuda related packages do.
