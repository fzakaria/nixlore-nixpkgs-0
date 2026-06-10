From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtpms: fix building with `-march=x86-64-v4`
Date: Wed, 10 Jun 2026 18:04:30 +0000
Message-ID: <530222.c4673003473@nixpkgs.nixlore.dev>
In-Reply-To: <530222@nixpkgs.nixlore.dev>
References: <530222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530222#issuecomment-4673003473
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we're using a snapshot of main there

#524592

> you can use fetchurl.

Still requires patch file when backporting to `26.05` as it's using tag `v0.10.2` as src.
