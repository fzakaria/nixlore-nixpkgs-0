From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] various: unpin old GCCs
Date: Sat, 16 Aug 2025 23:04:20 +0000
Message-ID: <434139.c3193954962@nixpkgs.nixlore.dev>
In-Reply-To: <434139@nixpkgs.nixlore.dev>
References: <434139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434139#issuecomment-3193954962
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, uh, going by https://github.com/GPUOpen-Drivers/gpurt/issues/5 it sort of looks like some kind of cursed UB in `directx-shader-compiler` that only happens on 32 bit and that the old GCC masks? Very cool. I’m going to see if disabling LTO fixes it or something.
