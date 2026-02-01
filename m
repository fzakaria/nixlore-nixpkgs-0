From: "timhae" <timhae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nice-dcv-client: update to 2025.0.8846-1
Date: Sun, 01 Feb 2026 16:20:10 +0000
Message-ID: <465012.c3831324671@nixpkgs.nixlore.dev>
In-Reply-To: <465012@nixpkgs.nixlore.dev>
References: <465012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465012#issuecomment-3831324671
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, would you mind updating to 2025.0.8846-1? Thanks! I also had to add these libraries
```
        ffmpeg_7.lib # instead of ffmpeg.lib
        nspr
        nss
        at-spi2-atk
        libxcomposite
        libgbm
```
this resolves #361129
