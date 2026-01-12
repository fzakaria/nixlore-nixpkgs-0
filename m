From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] silverbullet: 2.0.0 -> 2.3.0
Date: Mon, 12 Jan 2026 17:58:51 +0000
Message-ID: <478518.c3739788720@nixpkgs.nixlore.dev>
In-Reply-To: <478518@nixpkgs.nixlore.dev>
References: <478518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478518#issuecomment-3739788720
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could probably make it easier on yourself by making an `updateScript` that updates from the `finalAttrs.meta.platforms` attribute for each platform like we did with `yabai`or `1password`
