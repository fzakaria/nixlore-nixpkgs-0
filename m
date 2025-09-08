From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.12-rapidocr-onnxruntime
Date: Mon, 08 Sep 2025 14:05:32 +0000
Message-ID: <439898.c3266496251@nixpkgs.nixlore.dev>
In-Reply-To: <439898@nixpkgs.nixlore.dev>
References: <439898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439898#issuecomment-3266496251
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is the same as #388681? After #438551 was merged the `rapidocr-onnxruntime` package was reverted to the 1.x releases and we should backport the change that disabled the problematic tests with CUDA enabled
