From: "PopovNx" <PopovNx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: switch to SRI hash format
Date: Thu, 05 Nov 2026 21:27:48 +0000
Message-ID: <488569.r5792388071@nixpkgs.nixlore.dev>
In-Reply-To: <488569@nixpkgs.nixlore.dev>
References: <488569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488569#pullrequestreview-5792388071
X-GitHub-Login: PopovNx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

nixpkgs-review on x86_64-linux (current master): all 17 `dotnetPackages.*` build.

Rebuilds are only from sha256 to hash leaking into fetchNuGet's outer derivation env; outputs are byte-identical to master.

Reviewed-by: PopovNx <PopovNx@users.noreply.github.com>
