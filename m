From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: 4.4.12 -> 4.4.17
Date: Tue, 17 Mar 2026 05:38:07 +0000
Message-ID: <500373.r3958323423@nixpkgs.nixlore.dev>
In-Reply-To: <500373@nixpkgs.nixlore.dev>
References: <500373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500373#pullrequestreview-3958323423
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks!

Tested the binary on x86_64-linux, works well.

I don't see any issues in the diff, unfortunate that we need to build a whole flutter package for i18n. I also made a naive attempt at updating by removing `/auth` from the `sourceRoot`, but I didn't get far.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
