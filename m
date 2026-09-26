From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] minimal-bootstrap: Refactor for gcc-ng
Date: Sat, 26 Sep 2026 11:57:44 +0000
Message-ID: <532618.c5846069080@nixpkgs.nixlore.dev>
In-Reply-To: <532618@nixpkgs.nixlore.dev>
References: <532618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532618#issuecomment-5846069080
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should restore -O1 because the explicit bootstrap compiler optimization setting was dropped by this PR.

Thanks, fixed. Also added back `-O0` on libgcc and libstdcxx, analogously to how the newest merge base sets `CFLAGS_FOR_TARGET="-O0"`.
