From: "adibhanna" <adibhanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zennotes-desktop: 2.39.0 -> 2.45.0
Date: Sat, 05 Sep 2026 00:25:45 +0000
Message-ID: <558431.c5548040797@nixpkgs.nixlore.dev>
In-Reply-To: <558431@nixpkgs.nixlore.dev>
References: <558431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558431#issuecomment-5548040797
X-GitHub-Login: adibhanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restacked to 2.45.0 (released today; 2.44.0 went out earlier today as well, so this hop covers both). Same three-line diff against current master: version, src hash, npmDepsHash. Hashes come from the upstream Nix workflows linked in the description (nix-update run 33932421672, build-verified by nix-build run 33932697424 on the release commit).
