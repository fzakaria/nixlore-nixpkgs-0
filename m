From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stirling-pdf: disable automatic updates
Date: Sat, 10 Jan 2026 18:11:03 +0000
Message-ID: <478764.c3733331920@nixpkgs.nixlore.dev>
In-Reply-To: <478764@nixpkgs.nixlore.dev>
References: <478764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478764#issuecomment-3733331920
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to do this, IIRC `nix-update` handles the updating of `npmDeps` correctly.
I updated https://github.com/NixOS/nixpkgs/pull/465183 to also build the frontend.
