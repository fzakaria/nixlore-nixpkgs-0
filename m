From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fabric: 3.2.3 -> 3.2.3-unstable-2026-04-07
Date: Tue, 03 Nov 2026 09:00:28 +0000
Message-ID: <576874.c6599477546@nixpkgs.nixlore.dev>
In-Reply-To: <576874@nixpkgs.nixlore.dev>
References: <576874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576874#issuecomment-6599477546
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This switches to source to consume main, which is the unreleased v4 development branch. I think picking the fix onto the last released state is the cleaner approach, see https://github.com/NixOS/nixpkgs/pull/582594
