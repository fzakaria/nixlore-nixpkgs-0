From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add peakrdl utilities
Date: Wed, 01 Jul 2026 15:10:29 +0000
Message-ID: <460459.rc3507034255@nixpkgs.nixlore.dev>
In-Reply-To: <460459.rc3455911988@nixpkgs.nixlore.dev>
References: <460459@nixpkgs.nixlore.dev> <460459.rc3455911988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460459#discussion_r3507034255
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/peakrdl/default.nix b/pkgs/development/python-modules/peakrdl/default.nix

That's the thing though, the python module that is imported via the name `peakrdl` is only under the `peakrdl-cli` directory, with the pyproject name `peakrdl-cli`, there is no python source under the `peakrdl` directory
