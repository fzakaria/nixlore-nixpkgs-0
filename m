From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spoutwire: init at 0.4.5, pipedflow: init at 0.3.2
Date: Mon, 12 Oct 2026 16:08:26 +0000
Message-ID: <509289.c6128015282@nixpkgs.nixlore.dev>
In-Reply-To: <509289@nixpkgs.nixlore.dev>
References: <509289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509289#issuecomment-6128015282
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe instead of providing `spout2pw` as a package, it could be provided pre-installed as a proton version that could be used with the `PROTONPATH` environment variable for `umu-run` and with `programs.steam.extraCompatPackages`.

The package [`proton-ge-bin`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/pr/proton-ge-bin/package.nix) already exists and a `proton-ge-spout2pw-bin` (or `proton-ge-spout2pw`) could be created using <https://github.com/tasokait/proton-ge-spout2pw-fixes>.

This would simplify installation to just setting `programs.steam.extraCompatPackages = [ pkgs.proton-ge-spout2pw-bin ]`, however limits the Proton version used.

@tasokait would this work?
