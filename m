From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 38.0.3 -> 38.0.4
Date: Sun, 01 Mar 2026 15:26:55 +0000
Message-ID: <495474.c3980291184@nixpkgs.nixlore.dev>
In-Reply-To: <495474@nixpkgs.nixlore.dev>
References: <495474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495474#issuecomment-3980291184
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't know why I wasn't pinged by @nixpkgs-security-tracker in those issues, but it seems like 38.0.4 is still impacted by https://github.com/advisories/GHSA-852m-cvvp-9p4w and https://github.com/advisories/GHSA-243v-98vx-264h.
Maybe it's worth bumping the major? I'm not quite sure what level of stability people on the -stable release tag expect, given that wasmtime is still evolving a lot atm.
