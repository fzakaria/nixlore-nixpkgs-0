From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xvfb: convert build to meson
Date: Tue, 17 Feb 2026 18:39:20 +0000
Message-ID: <491422.c3916477843@nixpkgs.nixlore.dev>
In-Reply-To: <491422@nixpkgs.nixlore.dev>
References: <491422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491422#issuecomment-3916477843
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

eval fails due to https://github.com/NixOS/nixpkgs/commit/933109d459d2ecf96a7aa2d4eab9e6f78ec7afcb
(the fontutil alias has moved to `aliases.nix` and is thus not found by callPackage)
