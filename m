From: "hypevhs" <hypevhs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/monado: fix performance being degraded
Date: Fri, 27 Mar 2026 03:35:45 +0000
Message-ID: <503439.c4139914514@nixpkgs.nixlore.dev>
In-Reply-To: <503439@nixpkgs.nixlore.dev>
References: <503439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503439#issuecomment-4139914514
X-GitHub-Login: hypevhs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is possible that `XRT_COMPOSITOR_COMPUTE` is no longer necessary. Are there any forks/branches still widely in-use that are from before it was [made default on linux targets][1]?

[1]: https://gitlab.freedesktop.org/monado/monado/-/merge_requests/2558
