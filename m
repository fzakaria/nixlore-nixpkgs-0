From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.9.8 -> 0.9.9
Date: Thu, 13 Nov 2025 05:11:30 +0000
Message-ID: <461134.c3525424865@nixpkgs.nixlore.dev>
In-Reply-To: <461134@nixpkgs.nixlore.dev>
References: <461134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461134#issuecomment-3525424865
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because the builds are done on master, which doesn't contain https://github.com/NixOS/nixpkgs/pull/457247.
A quick `nix eval -L -f . python3Packages.uv-build` does say that uv-build stays at 0.9.7 on staging.
