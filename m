From: "somasis" <somasis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages.libquotient: 0.9.1 -> 0.9.5; fix use by library consumers
Date: Mon, 27 Oct 2025 20:36:13 +0000
Message-ID: <455083.c3453207489@nixpkgs.nixlore.dev>
In-Reply-To: <455083@nixpkgs.nixlore.dev>
References: <455083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455083#issuecomment-3453207489
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just build this without the patch and it worked with 0.9.5. It looks like they already added support in [quotient-im/libQuotient#883](https://github.com/quotient-im/libQuotient/pull/883). Updating to 0.9.5 will therefore be enough.

libquotient doesn't fail to build with the patch, it's consumers of libquotient like neochat that fail when trying to link to Qt6::CorePrivate, which is what the patch fixes.
