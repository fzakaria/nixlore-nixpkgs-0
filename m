From: "pixelb" <pixelb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: 9.11 -> 9.12
Date: Thu, 17 Sep 2026 08:27:05 +0000
Message-ID: <564032.c5711340439@nixpkgs.nixlore.dev>
In-Reply-To: <564032@nixpkgs.nixlore.dev>
References: <564032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564032#issuecomment-5711340439
X-GitHub-Login: pixelb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suggest applying the patch @pixelb wrote, named `0001-env-printenv-only-quote-when-outputting-to-terminals.patch` [3]. That will make it only quote when standard output is a terminal, which should avoid the issues. 

The cleanest patch against 9.12 should be https://github.com/coreutils/coreutils/commit/782a1e5b.patch
