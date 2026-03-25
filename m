From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadabra2: fix build with boost 1.89
Date: Wed, 25 Mar 2026 08:31:41 +0000
Message-ID: <502383.rc2986609563@nixpkgs.nixlore.dev>
In-Reply-To: <502383.rc2973398070@nixpkgs.nixlore.dev>
References: <502383@nixpkgs.nixlore.dev> <502383.rc2973398070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502383#discussion_r2986609563
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cadabra2/package.nix b/pkgs/by-name/ca/cadabra2/package.nix

Thank you for reviewing! Didn't realize there is already a tag for it.
I tried to use the tag version, however the `versionCheckPhase` failed.
It seems upstream already bumped version to `2.5.15` which causes the version output to mismatch.
