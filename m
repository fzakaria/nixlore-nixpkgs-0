From: "mara004" <mara004@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pdfium: init at 7749; pdfium-binaries: alias to pdfium; pdfium-binaries-v8: drop
Date: Thu, 07 May 2026 23:46:18 +0000
Message-ID: <513864.c4401969982@nixpkgs.nixlore.dev>
In-Reply-To: <513864@nixpkgs.nixlore.dev>
References: <513864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513864#issuecomment-4401969982
X-GitHub-Login: mara004
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some nice hints here.
For instance, I wasn't aware of `//build/toolchain/linux/unbundle/BUILD.gn` yet.
And I didn't have `use_lld` on my mind either, but had run into the same issue. I'd solved it in a slightly different way, by dynamically patching in the absolute path to lld.
