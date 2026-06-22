From: "aln730" <aln730@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] timeular: 6.9.1 -> 6.9.5, rename to early
Date: Mon, 22 Jun 2026 13:20:38 +0000
Message-ID: <525187.c4768731603@nixpkgs.nixlore.dev>
In-Reply-To: <525187@nixpkgs.nixlore.dev>
References: <525187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525187#issuecomment-4768731603
X-GitHub-Login: aln730
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that appimageTools.wrapType2 itself doesn't pass strictDeps/__structuredAttrs through to the derivation it produces. Could we bypass the CI? @SuperSandro2000 @ktor
