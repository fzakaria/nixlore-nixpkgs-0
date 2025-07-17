From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tencentcloud-sdk-python: 3.0.1423 -> 3.0.1424
Date: Thu, 17 Jul 2025 00:21:24 +0000
Message-ID: <425928.r3027318335@nixpkgs.nixlore.dev>
In-Reply-To: <425928@nixpkgs.nixlore.dev>
References: <425928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425928#pullrequestreview-3027318335
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, the failure is due to `open-webui`'s dependency on `python313Packages.pgvector`, which [is broken](https://hydra.nixos.org/build/302697766).

Reviewed-by: mdaniels5757 <mdaniels5757@users.noreply.github.com>
