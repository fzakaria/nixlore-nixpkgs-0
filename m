From: "ImUrX" <ImUrX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slimevr-server: init
Date: Fri, 12 Dec 2025 19:51:41 +0000
Message-ID: <466042.c3647925074@nixpkgs.nixlore.dev>
In-Reply-To: <466042@nixpkgs.nixlore.dev>
References: <466042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466042#issuecomment-3647925074
X-GitHub-Login: ImUrX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah the configuration is generated at runtime and it even has automatic schema migration which is not very nix-friendly, [this is where the configPath is resolved](https://github.com/SlimeVR/SlimeVR-Server/blob/main/server/desktop/src/main/java/dev/slimevr/desktop/Main.kt#L248)
