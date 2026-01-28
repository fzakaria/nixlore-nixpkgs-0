From: "neon-mmd" <neon-mmd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/websurfx: init module
Date: Wed, 28 Jan 2026 10:38:30 +0000
Message-ID: <471684.c3810505799@nixpkgs.nixlore.dev>
In-Reply-To: <471684@nixpkgs.nixlore.dev>
References: <471684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471684#issuecomment-3810505799
X-GitHub-Login: neon-mmd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SchweGELBin I think redis should be false by default. Additionally, since actix-web is built-in, I feel like nginx isn't even necessary in the first place. Why is this enabled? My apologies if I'm mistaken.

I think the redis option should be enabled by default because hybrid caching is more reliable and depending on where you install `websurfx` on (like lets vps), this will give you a more stable experience like two layer caching advantages and many more.

> [!NOTE]
> Also, you can find the whole comparison and docs related to it here:
> https://github.com/neon-mmd/websurfx/blob/rolling/docs/features.md#tabular-summary
