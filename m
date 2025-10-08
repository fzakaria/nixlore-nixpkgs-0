From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uv: 0.8.23 -> 0.9.0
Date: Wed, 08 Oct 2025 04:29:14 +0000
Message-ID: <449568.c3379526595@nixpkgs.nixlore.dev>
In-Reply-To: <449568@nixpkgs.nixlore.dev>
References: <449568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449568#issuecomment-3379526595
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failed packages all specify `uv_build<0.9.0`.

But according to https://github.com/astral-sh/uv/releases/tag/0.9.0:
> There are no breaking changes to [uv_build](https://docs.astral.sh/uv/concepts/build-backend/). If you have an upper bound in your [build-system] table, you should update it.

I think it's safe to update each package to allow 0.9.0.
