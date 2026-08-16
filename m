From: "lunar-seal" <lunar-seal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sable-desktop: init at 1.21
Date: Sun, 16 Aug 2026 14:50:50 +0000
Message-ID: <548099.c5308019424@nixpkgs.nixlore.dev>
In-Reply-To: <548099@nixpkgs.nixlore.dev>
References: <548099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548099#issuecomment-5308019424
X-GitHub-Login: lunar-seal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sable-desktop now depends on the pnpm dependencies sableclient/matrixrtc and sableclient/tauri-plugin-livekit-mobile
They are normally compiled during pnpm install. However, that wont work with the pnpm fetcher, as scripts are disabled.

What I've done for now is to build them separately. I don't like this, but I am not aware of a cleaner solution.
