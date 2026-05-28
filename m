From: "imadnyc" <imadnyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasticity 25.3.x: stuttering & lag, unusable
Date: Thu, 28 May 2026 19:13:29 +0000
Message-ID: <487729.c4567402248@nixpkgs.nixlore.dev>
In-Reply-To: <487729@nixpkgs.nixlore.dev>
References: <487729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487729#issuecomment-4567402248
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Systemabel — sorry for the delay. #487732 has been rebased and bumped to 26.1.3 with the GPU fix you cherry-picked into your local overlay, so once it lands you should be able to drop the personal package. Confirmed locally that 26.1.3 + the patchelf/vulkan-loader fix initializes the GPU cleanly on Mesa 26 — no more `Passthrough is not supported` or `GLIBC_ABI_GNU2_TLS` errors.
