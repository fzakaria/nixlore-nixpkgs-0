From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelane: init at 3.0.0.dev47-unstable-2026-01-16
Date: Sat, 20 Dec 2025 21:50:06 +0000
Message-ID: <471712.c3678147226@nixpkgs.nixlore.dev>
In-Reply-To: <471712@nixpkgs.nixlore.dev>
References: <471712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471712#issuecomment-3678147226
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a note: OpenROAD must be built with Python packages and the ability to load libraries and be available to LibreLane for LibreLane to actually fully work in Nix (`librelane --smoke-test` must pass.) The Python package standalone isn't useful for much unless you have Docker installed or you have all of the requisite utilities in the Nix environment.

The overlays we use to get LibreLane working entirely in Nix are not up to nixpkgs standards and they would take a monumental effort to get them there. That's why I haven't bothered myself. https://github.com/librelane/librelane/blob/c68e32b888bb5f42fec75fa0d8bcc7fb8c994ab6/default.nix
