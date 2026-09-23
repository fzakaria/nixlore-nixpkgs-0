From: "aquanjsw" <aquanjsw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] _7zz: make array-bounds non-fatal for gcc 16
Date: Wed, 23 Sep 2026 12:35:06 +0000
Message-ID: <551961.c5794909080@nixpkgs.nixlore.dev>
In-Reply-To: <551961@nixpkgs.nixlore.dev>
References: <551961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551961#issuecomment-5794909080
X-GitHub-Login: aquanjsw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this patch on staging with gcc 16.2.0, which resolves the build failure of `_7zz` (and unblocks `yazi`)
