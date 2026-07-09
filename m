From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcpelauncher-{client,ui-qt}: 1.6.4-qt6 -> 1.7.6-qt6
Date: Thu, 09 Jul 2026 19:50:08 +0000
Message-ID: <539526.c4928950930@nixpkgs.nixlore.dev>
In-Reply-To: <539526@nixpkgs.nixlore.dev>
References: <539526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539526#issuecomment-4928950930
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm having 2 issues with this update
> 
> The first one is that the cursor gets smaller, I have to manually set XCURSOR_SIZE to fix it The second one is that the cursor doesn't behave properly in the menus if my monitor is scaled
> 
> This is on Hyprland 0.55.4
> 
> I still haven't tested the Xbox Live multiplayer but Lan works

Thanks for testing. Both versions use identical windowing dependencies, and upstream's `game-window` revision is unchanged.

Could you confirm that 1.6.4 does not show either issue in the same session, with the same monitor scale and Minecraft version? This would establish whether 1.7.6 introduced a regression.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
