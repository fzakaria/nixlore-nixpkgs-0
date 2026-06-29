From: "KalokaK" <KalokaK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vorta: 0.11.0 -> 0.11.5
Date: Mon, 29 Jun 2026 13:03:43 +0000
Message-ID: <472626.c4832903222@nixpkgs.nixlore.dev>
In-Reply-To: <472626@nixpkgs.nixlore.dev>
References: <472626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472626#issuecomment-4832903222
X-GitHub-Login: KalokaK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update is important as 0.11.0 is currently partially broken. Specifically (from the changelog of vorta 0.11.2):
- Bug fixes: Resolved KWallet password retrieval issues, fixed tree model crashes and performance problems, and corrected schedule initialization timing

I have run into this bug and for now patched with an overrideAttrs for my system, bumping the version of the package to 0.11.5
