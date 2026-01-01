From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.f3d: fix src hash
Date: Thu, 01 Jan 2026 00:07:07 +0000
Message-ID: <475387.c3703078134@nixpkgs.nixlore.dev>
In-Reply-To: <475387@nixpkgs.nixlore.dev>
References: <475387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475387#issuecomment-3703078134
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a cursory, non-exhaustive look, it seems like git lfs files have been replaced with the corresponding pointer files rather than the file contents (i.e. are not being rewritten once cloned) but I don't know why this change would've occurred.
