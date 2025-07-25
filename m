From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libheif: use absolute binary path in thumbnailer file
Date: Fri, 25 Jul 2025 21:36:20 +0000
Message-ID: <427112.c3120440514@nixpkgs.nixlore.dev>
In-Reply-To: <427112@nixpkgs.nixlore.dev>
References: <427112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427112#issuecomment-3120440514
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am a bit unsure if `libpixbufloader-heif.so` really belongs in `$out` when we have `$lib`. But save for that, LGTM
