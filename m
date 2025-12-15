From: "hexadecimalDinosaur" <hexadecimalDinosaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghidra: 11.4.2 -> 12.0 (+ ghidra-firmware-utils, wasm)
Date: Mon, 15 Dec 2025 13:49:43 +0000
Message-ID: <469200.c3655751999@nixpkgs.nixlore.dev>
In-Reply-To: <469200@nixpkgs.nixlore.dev>
References: <469200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469200#issuecomment-3655751999
X-GitHub-Login: hexadecimalDinosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think if a Ghidra version update breaks an extension that is unavoidable (due to API changes), would only merge to unstable to now, add the broken tag to the affected extension. If possible, could try making a patch to make the extension work, or opening an issue with the extension developer.
