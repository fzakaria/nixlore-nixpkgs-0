From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] minimal-bootstrap: Hook up with stdenv
Date: Fri, 16 Jan 2026 23:21:47 +0000
Message-ID: <479322.r3673136131@nixpkgs.nixlore.dev>
In-Reply-To: <479322@nixpkgs.nixlore.dev>
References: <479322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479322#pullrequestreview-3673136131
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nitpick: I see `${earlyBash}/bin/bash` is used in several places. Is there a reason `meta.mainProgram` isn't set in `pkgs/os-specific/linux/minimal-bootstrap/bash/common.nix` and the usage replaced with `lib.getExe earlyBash`?
