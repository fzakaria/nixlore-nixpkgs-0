From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: AV1 decoding artifacts on AMD GPUs after linux-firmware 20260810
Date: Tue, 18 Aug 2026 00:43:35 +0000
Message-ID: <553701.c5322008342@nixpkgs.nixlore.dev>
In-Reply-To: <553701@nixpkgs.nixlore.dev>
References: <553701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553701#issuecomment-5322008342
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream: https://gitlab.freedesktop.org/drm/amd/-/work_items/5615

Arch Linux reverted all the affected firmware here: https://gitlab.archlinux.org/archlinux/packaging/packages/linux-firmware/-/commit/ba3cc99c82cceac8c36befbfc5269baeec2f60cd

But it looks like the real fix is in mesa: https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/43787
