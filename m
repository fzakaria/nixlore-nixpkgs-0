From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "protobuf: 32.1 -> 33.0"
Date: Sun, 23 Nov 2025 12:19:43 +0000
Message-ID: <462737.c3567895303@nixpkgs.nixlore.dev>
In-Reply-To: <462737@nixpkgs.nixlore.dev>
References: <462737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462737#issuecomment-3567895303
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this already outdated? Running `nix-shell -I nixpkgs=$(git rev-parse --show-toplevel) -p python3.pkgs.tensorflow --run "python3 -c 'import google.protobuf; print(google.protobuf.__version__)'"`  on current master / staging-next returns 6.33.0 / 6.33.1

Came here because frigate doesn't builld.
