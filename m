From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: fixed-point args for derivation builders
Date: Fri, 21 Aug 2026 15:56:57 +0000
Message-ID: <489490.c5372205244@nixpkgs.nixlore.dev>
In-Reply-To: <489490@nixpkgs.nixlore.dev>
References: <489490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489490#issuecomment-5372205244
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about the `pkgs.runCommand*` builders?

Even though there could be some sort of `runCommand (finalAttrs: { }) "true"` interface, I see no reason not to use `stdenvNoCC.mkDerivation` with `buildCommand` instead.
