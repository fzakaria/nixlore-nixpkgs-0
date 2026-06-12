From: "LuckShiba" <LuckShiba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fix hardware-accelerated and DMABUF screen sharing
Date: Fri, 12 Jun 2026 02:40:04 +0000
Message-ID: <530836.c4686835546@nixpkgs.nixlore.dev>
In-Reply-To: <530836@nixpkgs.nixlore.dev>
References: <530836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530836#issuecomment-4686835546
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> unfortunately i don't think these changes work for me on my AMD gpu. all i did was use the discord package from this branch in place of discord in my dotfiles. am i missing anything?
> 
> i am running niri as well

@muni-corn, the only thing you should need is `hardware.graphics.enable` and the necessary drivers in `extraPackages` (but in AMD's case, it should already be in mesa). Unfortunately, I don't have an AMD GPU device to be able to test what else could be needed, so you'd have to check the logs in `.config/discord/logs/discord-webrtc_0`. If you want help in trying to figure it out, feel free to ping me on niri's Discord or Matrix rooms :)
