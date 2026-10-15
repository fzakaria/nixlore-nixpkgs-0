From: "jakobhellermann" <jakobhellermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libtas: 1.4.6 -> 1.4.7
Date: Thu, 15 Oct 2026 08:17:34 +0000
Message-ID: <500402.c6187673599@nixpkgs.nixlore.dev>
In-Reply-To: <500402@nixpkgs.nixlore.dev>
References: <500402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500402#issuecomment-6187673599
X-GitHub-Login: jakobhellermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To actually use libTAS on nix I had to make a change to the ICD loading (upstream PR https://github.com/clementgallet/libTAS/pull/763), so you might want to add this patch until that is merged: https://github.com/clementgallet/libTAS/commit/f99dec0b8c183fa46ef02140ba07fe652b5730c7.patch
