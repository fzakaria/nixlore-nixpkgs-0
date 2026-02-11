From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --diff argument
Date: Wed, 11 Feb 2026 17:44:20 +0000
Message-ID: <489208.c3885955177@nixpkgs.nixlore.dev>
In-Reply-To: <489208@nixpkgs.nixlore.dev>
References: <489208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489208#issuecomment-3885955177
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that `nix store diff-closures` outputs everything into `stdout`. That causes problems much like https://github.com/NixOS/nixpkgs/pull/489216.
What is the best way to redirect it to `stderr` here?
