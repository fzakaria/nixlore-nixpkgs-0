From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: 11.1.1 -> 12.0.0
Date: Sun, 06 Dec 2026 00:40:48 +0000
Message-ID: <596117.c7448559764@nixpkgs.nixlore.dev>
In-Reply-To: <596117@nixpkgs.nixlore.dev>
References: <596117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596117#issuecomment-7448559764
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we shouldn't block this on the flaky test on darwin. It has existing for a long time and it definitely not a regression here. AFAIK it doesn't happen very often in Hydra but does happen more consistently on GHA runners.
