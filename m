From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] minimal-bootstrap: Hook up with stdenv
Date: Sat, 17 Jan 2026 14:21:01 +0000
Message-ID: <479322.c3763908694@nixpkgs.nixlore.dev>
In-Reply-To: <479322@nixpkgs.nixlore.dev>
References: <479322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479322#issuecomment-3763908694
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nitpick: I see `${earlyBash}/bin/bash` is used in several places. Is there a reason `meta.mainProgram` isn't set in `pkgs/os-specific/linux/minimal-bootstrap/bash/common.nix` and the usage replaced with `lib.getExe earlyBash`?

Thanks, this makes sense. I've updated the usage in the last commit for this.
