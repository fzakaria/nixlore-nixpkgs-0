From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: migrate callPackage to by-name
Date: Sun, 05 Oct 2025 12:25:11 +0000
Message-ID: <446807.rc2404460191@nixpkgs.nixlore.dev>
In-Reply-To: <446807.rc2404427329@nixpkgs.nixlore.dev>
References: <446807@nixpkgs.nixlore.dev> <446807.rc2404427329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446807#discussion_r2404460191
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lutris-unwrapped/package.nix b/pkgs/by-name/lu/lutris-unwrapped/package.nix

I'm afraid that may collide with other treewides, so this is way i kept it out of the equation. Plus my demand to deal with `pyproject` format made the diff quite longer already :sweat_smile:
