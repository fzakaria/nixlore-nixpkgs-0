From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add peakrdl utilities
Date: Sun, 28 Jun 2026 18:13:10 +0000
Message-ID: <460459.rc3488324666@nixpkgs.nixlore.dev>
In-Reply-To: <460459.rc3455911988@nixpkgs.nixlore.dev>
References: <460459@nixpkgs.nixlore.dev> <460459.rc3455911988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460459#discussion_r3488324666
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/peakrdl/default.nix b/pkgs/development/python-modules/peakrdl/default.nix

I think this is a bit of a weird case, where the upstream project declares the name of the project is `peakrdl-cli` in their [pyproject.toml](https://github.com/SystemRDL/PeakRDL/blob/9b6e39a7a8f9b98cd5aad2684ca22df257db0cf3/peakrdl-cli/pyproject.toml#L6), but actually exposes a python module at runtime called `peakrdl` [here](https://github.com/SystemRDL/PeakRDL/tree/main/peakrdl-cli/src/peakrdl). There is, in addition to this python module, an executable that is exposed for actually interfacing with peakrdl and it's various plugins for end users. Any suggestions on what to do in that case?
