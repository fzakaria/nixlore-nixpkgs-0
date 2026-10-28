From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openrocket: 23.09 -> 24.12
Date: Wed, 28 Oct 2026 18:41:58 +0000
Message-ID: <577876.rc4404654141@nixpkgs.nixlore.dev>
In-Reply-To: <577876.patch.bd93274e508a@nixpkgs.nixlore.dev>
References: <577876@nixpkgs.nixlore.dev> <577876.patch.bd93274e508a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577876#discussion_r4404654141
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrocket/use-nixpkgs-jogl.patch b/pkgs/by-name/op/openrocket/use-nixpkgs-jogl.patch

Should this part not be system-dependent?
`x86_64-linux` -> `linux-amd64`
`aarch64-linux` -> `linux-aarch64`
`aarch64-darwin` does not seem to have the `*-natives-*` stuff, but does have everything else.
