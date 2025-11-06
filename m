From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: needs to be build locally when config.rocmSupport is enabled
Date: Thu, 06 Nov 2025 10:20:21 +0000
Message-ID: <459100.c3496389975@nixpkgs.nixlore.dev>
In-Reply-To: <459100@nixpkgs.nixlore.dev>
References: <459100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459100#issuecomment-3496389975
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the original PR did in fact tried to prevent `onnxruntime` for Firefox to not be build with ROCm: https://github.com/NixOS/nixpkgs/pull/454399#discussion_r2463190260. But this override was dropped before merging.

CC @LunNova.
