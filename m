From: "jasanfarah" <jasanfarah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kamal-proxy: 0.9.2 -> 0.10.2
Date: Wed, 04 Nov 2026 17:05:56 +0000
Message-ID: <582614.r5772482168@nixpkgs.nixlore.dev>
In-Reply-To: <582614@nixpkgs.nixlore.dev>
References: <582614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582614#pullrequestreview-5772482168
X-GitHub-Login: jasanfarah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

The reason for pinning go module version is that go.mod requires Go >= 1.27.1, which is newer than the current default toolchain, so pinning makes sense in this case. good catch!

Reviewed-by: jasanfarah <jasanfarah@users.noreply.github.com>
