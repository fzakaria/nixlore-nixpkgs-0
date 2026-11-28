From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodium: fix loongarch64-linux build
Date: Sat, 28 Nov 2026 22:01:34 +0000
Message-ID: <591421.c7246442533@nixpkgs.nixlore.dev>
In-Reply-To: <591421@nixpkgs.nixlore.dev>
References: <591421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591421#issuecomment-7246442533
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this is related to LoongArch Electron builds having [`link_pulseaudio = true`](https://github.com/darkyzhou/electron/blob/a6e85a3c0e9ff8fd4508a9b6f31d1cd47d006aa0/build/args/release.gn#L40)?
