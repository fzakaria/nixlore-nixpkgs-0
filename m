From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_27: 1.27.4 -> 1.27.5
Date: Wed, 09 Dec 2026 00:29:14 +0000
Message-ID: <599489.r6252024690@nixpkgs.nixlore.dev>
In-Reply-To: <599489@nixpkgs.nixlore.dev>
References: <599489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599489#pullrequestreview-6252024690
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built some things on amd64, and cross-compiled a bit, and encountered no issues. The only thing that caught my eye of the upstream changelog was this commit: https://github.com/golang/go/commit/6990a1564e5ced9b7d2e5bf31bfd5697d9f6cfd6. But we disable the sumdb in buildGoModule anyway, so no issues in any case.

Reviewed-by: GraysonTinker <GraysonTinker@users.noreply.github.com>
