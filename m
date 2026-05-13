From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: 0.3.32 -> 0.3.33
Date: Wed, 13 May 2026 23:22:10 +0000
Message-ID: <513589.c4445943747@nixpkgs.nixlore.dev>
In-Reply-To: <513589@nixpkgs.nixlore.dev>
References: <513589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513589#issuecomment-4445943747
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was because this breaks Sage on aarch64, and I wanted to check if it was an OpenBLAS bug or not before updating (https://github.com/sagemath/sage/issues/42127); Sage is already broken with 0.3.32 thanks to linbox anyway, though, so we may as well do the update.
