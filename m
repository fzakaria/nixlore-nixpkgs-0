From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qt6: 6.11.2 -> 6.12.0
Date: Wed, 14 Oct 2026 06:27:54 +0000
Message-ID: <568749.c6162345664@nixpkgs.nixlore.dev>
In-Reply-To: <568749@nixpkgs.nixlore.dev>
References: <568749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568749#issuecomment-6162345664
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: qtwebengine built on darwin shortly before this update and it doesn't build anymore: https://hydra.nixos.org/job/nixpkgs/staging-next/qt6Packages.qtwebengine.aarch64-darwin
(a couple hundred Hydra jobs depend on it, but I don't know if it's a practically important package there)
