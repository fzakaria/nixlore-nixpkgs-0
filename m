From: "lnk3" <lnk3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] appimageTools.wrapType2: fnOrAttrs argument support
Date: Wed, 08 Jul 2026 15:58:22 +0000
Message-ID: <519730.c4916705959@nixpkgs.nixlore.dev>
In-Reply-To: <519730@nixpkgs.nixlore.dev>
References: <519730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519730#issuecomment-4916705959
X-GitHub-Login: lnk3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @RossSmyth I still had fun trying. Now I just need time to learn what they did in the PR. 
It seems to me that my change didn't respect `overrideAttrs` while they use [`extendMkDerivation`](https://noogle.dev/f/lib/extendMkDerivation/) to support it. 
Anyway I agree, the other PR is better, as you said.
