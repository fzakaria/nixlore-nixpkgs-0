From: "aln730" <aln730@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] timeular: 6.9.1 -> 6.9.5, rename to early
Date: Sun, 28 Jun 2026 17:29:13 +0000
Message-ID: <525187.c4826855256@nixpkgs.nixlore.dev>
In-Reply-To: <525187@nixpkgs.nixlore.dev>
References: <525187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525187#issuecomment-4826855256
X-GitHub-Login: aln730
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/534071 also had the same issue with CI and they were bypassed. This https://github.com/NixOS/nixpkgs/pull/498806 is working on fixing by making appimageTools.{wrapAppImage,wrapType2} support the finalAttrs pattern via lib.extendMkDerivation.
