From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: mark as broken on aarch64-linux (last successful Hydra build 2024)
Date: Sun, 20 Sep 2026 18:43:01 +0000
Message-ID: <565239.c5751835777@nixpkgs.nixlore.dev>
In-Reply-To: <565239@nixpkgs.nixlore.dev>
References: <565239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565239#issuecomment-5751835777
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

honestly, there is no need to do (linux aarch64) + (darwin) when isAarch64 covers both cases. You can change this for all 3 packages. just test for stdenv.hostPlatform.isAarch64
