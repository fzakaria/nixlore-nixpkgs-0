From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lemonade-ai: init at 10.8.1, nixos/lemonade-ai: init
Date: Mon, 13 Apr 2026 16:29:23 +0000
Message-ID: <498314.c4238014927@nixpkgs.nixlore.dev>
In-Reply-To: <498314@nixpkgs.nixlore.dev>
References: <498314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498314#issuecomment-4238014927
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works well so far, tested derivation and module. 

Also added `sd-server` via  `LEMONADE_SDCPP_CPU_BIN` pointing to `stable-diffusion-cpp` and `LEMONADE_SDCPP_ROCM_BIN` pointing to `stable-diffusion-cpp-rocm`, which worked well too.

Tried to add a valid `LEMONADE_KOKORO_CPU_BIN` as well, which was detected, but did not end up working.
