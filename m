From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: use upstream Vulkan layer names
Date: Tue, 24 Nov 2026 23:09:02 +0000
Message-ID: <592721.c7147070891@nixpkgs.nixlore.dev>
In-Reply-To: <592721@nixpkgs.nixlore.dev>
References: <592721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592721#issuecomment-7147070891
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry where in v0.7.0 was this fixed (specifically what commit)? I don't see a relevant fix in the changelog: https://github.com/flightlessmango/MangoHud/releases/tag/v0.7.0. From what I remember, the workaround was needed for a change that was made in `vulkan-loader`: https://github.com/KhronosGroup/Vulkan-Loader/commit/c3eb97de22e9e2eec061be897dcf13f2c0759788.

I'm not sure if it's still necessary (I will try testing this out myself), but I want to make sure the root cause was actually addressed instead of trusting an explanation that Claude could've hallucinated.
