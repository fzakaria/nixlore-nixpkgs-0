From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ath9k-htc-blobless-firmware{,-unstable}: fix build by switching to gcc14Stdenv
Date: Sun, 20 Sep 2026 14:18:48 +0000
Message-ID: <561916.c5750363916@nixpkgs.nixlore.dev>
In-Reply-To: <561916@nixpkgs.nixlore.dev>
References: <561916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561916#issuecomment-5750363916
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64 stable failure seems to be related to `gmp-5.0.5` dependency, unrelated to this PR.
