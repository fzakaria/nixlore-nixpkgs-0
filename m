From: "Go08er" <Go08er@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] linux_zen: 6.18.13 -> 6.19.5
Date: Tue, 03 Mar 2026 20:06:39 +0000
Message-ID: <496157.c3993250924@nixpkgs.nixlore.dev>
In-Reply-To: <496157@nixpkgs.nixlore.dev>
References: <496157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496157#issuecomment-3993250924
X-GitHub-Login: Go08er
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please do not merge Linux ZEN kernel v6.19.5-zen1; this kernel contains a severe iommu regression 
. I would also recommend removing it from unstable. see https://github.com/zen-kernel/zen-kernel/issues/401
