From: "GabrielReynes" <GabrielReynes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: fix Vulkan ICD discovery
Date: Sun, 12 Apr 2026 13:32:55 +0000
Message-ID: <509225.c4231608071@nixpkgs.nixlore.dev>
In-Reply-To: <509225@nixpkgs.nixlore.dev>
References: <509225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509225#issuecomment-4231608071
X-GitHub-Login: GabrielReynes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested on Wayland (Hyprland, NVIDIA RTX 4060, proprietary driver 595.58.03) without issues — both WebGPU via `navigator.gpu.requestAdapter()` and launching with `--enable-features=Vulkan` work fine.
