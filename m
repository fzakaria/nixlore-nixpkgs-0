From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] btop: Security wrapper add cap perfmon+ep
Date: Wed, 31 Dec 2025 15:50:19 +0000
Message-ID: <474935.c3702423312@nixpkgs.nixlore.dev>
In-Reply-To: <474935@nixpkgs.nixlore.dev>
References: <474935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474935#issuecomment-3702423312
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `pkgs.btop.override { cudaSupport = false; rocmSupport = true; }`

Yes although it's called btop-rocm. But I have also tested the normal variant, and they are the same as what I said above, and I don’t see any difference.
