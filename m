From: "PandeCode" <PandeCode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgpu-native: 27.0.4.0 -> 29.0.1.1
Date: Tue, 28 Jul 2026 13:48:20 +0000
Message-ID: <536371.c5104984895@nixpkgs.nixlore.dev>
In-Reply-To: <536371@nixpkgs.nixlore.dev>
References: <536371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536371#issuecomment-5104984895
X-GitHub-Login: PandeCode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it is done. @niklaskorz
https://github.com/pygfx/wgpu-py/pull/816 in their release [v0.32.0](https://github.com/pygfx/wgpu-py/releases/tag/v0.32.0) last week includes this. Probably haven't updated their documentation. Also rendercanvas [v2.7.1](https://github.com/pygfx/rendercanvas/releases/tag/v2.7.1). An upgrade for #536378.

Not sure about the rules on multi-package updates, Could just do a joint wgpu-native, python3Packages.rendercanvas and python3Packages.wgpu-py, ... ?
