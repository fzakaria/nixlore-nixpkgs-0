From: "silikeite" <silikeite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: patchelf failures caused by 0.19.2
Date: Wed, 28 Oct 2026 09:44:44 +0000
Message-ID: <577387.c6465707889@nixpkgs.nixlore.dev>
In-Reply-To: <577387@nixpkgs.nixlore.dev>
References: <577387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577387#issuecomment-6465707889
X-GitHub-Login: silikeite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/579810 (for packages attempting to connect via JACK) might also be caused by this, reverting the affected packages to unstable prior to the patchelf upgrade fixes the affected packages.

Not skilled enough myself though to prove prove if the issue is due to patchelf or if it's a problem in JACK/ALSA/Pipewire so putting that disclaimer ahead.
