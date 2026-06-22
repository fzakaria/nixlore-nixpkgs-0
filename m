From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add peakrdl utilities
Date: Mon, 22 Jun 2026 22:48:15 +0000
Message-ID: <460459.rc3455911988@nixpkgs.nixlore.dev>
In-Reply-To: <460459.patch.3820520ea9b6@nixpkgs.nixlore.dev>
References: <460459@nixpkgs.nixlore.dev> <460459.patch.3820520ea9b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460459#discussion_r3455911988
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/peakrdl/default.nix b/pkgs/development/python-modules/peakrdl/default.nix

This is the peakrdl-cli, not https://pypi.org/project/peakrdl/.
It should be moved to `pkgs/by-name/pe/peakrdl-cli`.
