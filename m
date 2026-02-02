From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fftw: enable neon for aarch64
Date: Mon, 02 Feb 2026 23:43:51 +0000
Message-ID: <484649.r3742115533@nixpkgs.nixlore.dev>
In-Reply-To: <484649@nixpkgs.nixlore.dev>
References: <484649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484649#pullrequestreview-3742115533
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

fftw does have dynamic dispatch: https://github.com/FFTW/fftw3/blob/7947c101a5b724fe8b9784218388b46d7e247132/simd-support/neon.c#L39

Reviewed-by: NickCao <NickCao@users.noreply.github.com>
