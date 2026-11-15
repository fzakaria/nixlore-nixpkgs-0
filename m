From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: use generic builder for toolchain
Date: Sun, 15 Nov 2026 22:01:09 +0000
Message-ID: <588386.r5913137632@nixpkgs.nixlore.dev>
In-Reply-To: <588386@nixpkgs.nixlore.dev>
References: <588386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588386#pullrequestreview-5913137632
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yeah that looks pretty good to me. Main thing I would change it just `extraPatches` -> `patches` so it operates like "normal" derivation builder.

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>
