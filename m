From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libressl: add 4.3.1, remove unsupported 4.1.2, add myself as maintainer
Date: Fri, 01 May 2026 20:33:05 +0000
Message-ID: <515600.c4361502648@nixpkgs.nixlore.dev>
In-Reply-To: <515600@nixpkgs.nixlore.dev>
References: <515600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515600#issuecomment-4361502648
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, when trying this out on my own server, there is a regression where `libcrypto.so.57` now requires an executable stack. I vaguely recall seeing this problem before, will look into it, please don’t merge in the meantime. **Edit:** Ah yes, [this](https://github.com/NixOS/nixpkgs/blob/0ce6ccb30fce33e82295f7462d3894f791230dfd/pkgs/by-name/li/libressl/default.nix#L35-L40) must be broken by the release :thinking:
