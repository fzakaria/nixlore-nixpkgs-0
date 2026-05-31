From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-x11: patched Discord Canary NVENC screenshare regresses after NVIDIA kernel-modules refactor
Date: Sun, 31 May 2026 11:45:32 +0000
Message-ID: <523958.c4586588677@nixpkgs.nixlore.dev>
In-Reply-To: <523958@nixpkgs.nixlore.dev>
References: <523958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523958#issuecomment-4586588677
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/relativemodder/discord-linux-vulkan-video-patcher/issues/5 implies that this patch is no longer required with recent releases. In addition I can't reproduce this since the provided patch no longer builds with `nixos-26.05`.

The `out/opt/DiscordCanary/resources/discord_voice/` folder no longer contains source code, but an asar package.
