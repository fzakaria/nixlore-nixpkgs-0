From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfaketime: add patch for gcc 16
Date: Thu, 02 Jul 2026 06:38:41 +0000
Message-ID: <537420.c4862891032@nixpkgs.nixlore.dev>
In-Reply-To: <537420@nixpkgs.nixlore.dev>
References: <537420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537420#issuecomment-4862891032
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The docs say

> If the patch file contains short commit hashes, use `fetchpatch` instead of `fetchpatch2` ([tracking issue](https://github.com/NixOS/nixpkgs/issues/257446)). 

And this patch is fetched from github which produces short commit hashes by default, so I think `fetchpatch` is the right choice.
