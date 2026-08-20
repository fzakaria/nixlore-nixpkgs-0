From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.aarch64-multiplatform.rustc
Date: Thu, 20 Aug 2026 12:28:06 +0000
Message-ID: <554634.c5355878201@nixpkgs.nixlore.dev>
In-Reply-To: <554634@nixpkgs.nixlore.dev>
References: <554634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554634#issuecomment-5355878201
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran a bisect `--first-parent` and the first bad commit is c58ada2eda15d0576e9a2ad74bd8f2318509a40f related to this staging-merge : #432489
