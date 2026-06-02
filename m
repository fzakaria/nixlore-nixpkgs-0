From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.11] nixos/incus-agent: pin to non-lts
Date: Tue, 02 Jun 2026 18:04:32 +0000
Message-ID: <527231.c4605604875@nixpkgs.nixlore.dev>
In-Reply-To: <527231@nixpkgs.nixlore.dev>
References: <527231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527231#issuecomment-4605604875
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Successfully built

NIXPKGS_ALLOW_INSECURE=1 nom build -f . nixosTests.incus-lts.virtual-machine --argstr system x86_64-linux --impure
nom build -f . nixosTests.incus.virtual-machine --argstr system x86_64-linux
