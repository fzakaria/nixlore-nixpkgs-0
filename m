From: "xilec" <xilec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Thu, 14 May 2026 04:50:44 +0000
Message-ID: <507754.c4447647598@nixpkgs.nixlore.dev>
In-Reply-To: <507754@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#issuecomment-4447647598
X-GitHub-Login: xilec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philocalyst Verified the latest revision on NixOS x86_64-linux — `nix-build -A handy` clean (62/62 tests), and a light runtime check passes: Vulkan picks up both GPUs, `cpal` opens the default device, and `--toggle-transcription`/`--cancel` round-trip through single-instance correctly.
