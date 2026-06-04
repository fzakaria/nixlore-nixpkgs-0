From: "octvs" <octvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6.qtwebengine: dependent apps hang on start with GBM warning on NVIDIA
Date: Thu, 04 Jun 2026 09:45:17 +0000
Message-ID: <508998.c4620956240@nixpkgs.nixlore.dev>
In-Reply-To: <508998@nixpkgs.nixlore.dev>
References: <508998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508998#issuecomment-4620956240
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used the QTWEBENGINE_FORCE_USE_GBM fix until [the mentioned PR][1] landed, now `qutebrowser` works without the need for the env var.

[1]: https://github.com/NixOS/nixpkgs/issues/508998#issuecomment-4355595781
