From: "Sejder" <Sejder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glances: 4.5.7 -> 4.5.9
Date: Fri, 13 Nov 2026 08:52:04 +0000
Message-ID: <587533.c6848407471@nixpkgs.nixlore.dev>
In-Reply-To: <587533@nixpkgs.nixlore.dev>
References: <587533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587533#issuecomment-6848407471
X-GitHub-Login: Sejder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aarch64-linux failure is pre-existing: Hydra fails 4.5.7 on aarch64-linux with the same test (https://hydra.nixos.org/build/352371290). I can open a follow-up PR that disables it on aarch64-linux.
