From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtw89: remove
Date: Sat, 17 Oct 2026 08:17:06 +0000
Message-ID: <575152.c6231638041@nixpkgs.nixlore.dev>
In-Reply-To: <575152@nixpkgs.nixlore.dev>
References: <575152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575152#issuecomment-6231638041
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `else`-side is `null`, so kernels should still build even after an upgrade to a newer kernel, no?
I.e. they're not using the module, but the attribute.
