From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Sun, 04 Oct 2026 18:03:54 +0000
Message-ID: <491344.c5982861049@nixpkgs.nixlore.dev>
In-Reply-To: <491344@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#issuecomment-5982861049
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MattSturgeon the update helper and JSON pins are included. I addressed the wrapper, icon, plugin-list, licensing, and NXM registration feedback, and squashed everything into one commit.

[Hosted validation](https://github.com/caniko/nixpkgs-review-gha/actions/runs/37225610185) passes for `vortex` and its packaging regressions at `973969c6a836`. The tagged Flatpak manifest remains Yarn-based; Nexus-Mods/Vortex#23517 was closed without merging.

Could you re-review, particularly whether x86_64-only support and the experimental Linux warning are acceptable for initial inclusion?

AI-assisted: OpenCode (Sol-6.1).
