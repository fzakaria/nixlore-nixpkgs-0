From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Swap: Ensure directory existence before creating swapfile with dd
Date: Fri, 31 Oct 2025 07:58:15 +0000
Message-ID: <439965.r3402943178@nixpkgs.nixlore.dev>
In-Reply-To: <439965@nixpkgs.nixlore.dev>
References: <439965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439965#pullrequestreview-3402943178
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I was concerned for a moment about file / directory permissions, but it looks like we already address that with a `UMask` setting in the systemd unit.

Reviewed-by: ElvishJerricco <ElvishJerricco@users.noreply.github.com>
