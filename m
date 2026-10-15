From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixPackageSets.git.lix: 2.96.0-pre-20260408_bc9fb560ac2d -> 2.97.0-pre-20261014_3c5f629014e9
Date: Thu, 15 Oct 2026 22:57:41 +0000
Message-ID: <574633.c6204011680@nixpkgs.nixlore.dev>
In-Reply-To: <574633@nixpkgs.nixlore.dev>
References: <574633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574633#issuecomment-6204011680
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can we just update to a newer `lixPackageSets.git`? current main can handle the mimalloc option just fine. having it be older than a stable release (`lixPackageSets.lix_2_96`) is an edge case, and i don't think it's worth making the logic weirder just for this.
