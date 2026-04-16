From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.sierra-breeze-enhanced: fix build for QT 6.10
Date: Thu, 16 Apr 2026 08:57:18 +0000
Message-ID: <510532.c4258699424@nixpkgs.nixlore.dev>
In-Reply-To: <510532@nixpkgs.nixlore.dev>
References: <510532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510532#issuecomment-4258699424
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be backport to `release-25.11` as it fails to build since `2025-10-22`: https://hydra.nixos.org/build/310403482 due to #449572.
