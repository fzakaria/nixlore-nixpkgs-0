From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: add shebang fixup hook
Date: Sun, 26 Oct 2025 17:12:55 +0000
Message-ID: <449340.c3448705604@nixpkgs.nixlore.dev>
In-Reply-To: <449340@nixpkgs.nixlore.dev>
References: <449340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449340#issuecomment-3448705604
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

about the fact that it was reverted upstream: the discussion about it is here https://github.com/pypa/installer/issues/107 and if I understand correctly what upstream [recommends](https://github.com/pypa/installer/issues/107#issuecomment-1065156824) is to use `installer` as a library and to use it in a nixpkgs-specific installer. That sounds more effort that maintaining this patch.
