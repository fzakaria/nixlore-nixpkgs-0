From: "Knuspii" <Knuspii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vitejs: 7.3.1 -> 8.0.0
Date: Mon, 23 Mar 2026 17:45:42 +0000
Message-ID: <500572.r3993520264@nixpkgs.nixlore.dev>
In-Reply-To: <500572@nixpkgs.nixlore.dev>
References: <500572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500572#pullrequestreview-3993520264
X-GitHub-Login: Knuspii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

nixpkgs-review shows build failures on Linux (libstdc++ / libgcc missing in prebuilt binaries).

Looks like autoPatchelfHook needs the corresponding libraries in buildInputs.
