From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polars: 1.42.1 -> 2.1.0, use mold linker
Date: Mon, 02 Nov 2026 20:16:37 +0000
Message-ID: <582022.c6587450257@nixpkgs.nixlore.dev>
In-Reply-To: <582022@nixpkgs.nixlore.dev>
References: <582022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582022#issuecomment-6587450257
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I was rebuilding polars for the great unvendoring in #580676 I tried it with Wild, but did not see much difference. I'm not completely sure as to why this patch is better but my guess is maybe overriding it in buildPythonPackage makes it work? I also tried this diff but with Wild and they are about the same in terms of improvement.
