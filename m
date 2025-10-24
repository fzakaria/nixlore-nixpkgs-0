From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasilibc: disable libcxxhardeningfast and libcxxhardeningextensive
Date: Fri, 24 Oct 2025 07:33:41 +0000
Message-ID: <455043.c3441540648@nixpkgs.nixlore.dev>
In-Reply-To: <455043@nixpkgs.nixlore.dev>
References: <455043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455043#issuecomment-3441540648
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM! A lot of the usual hardening can't work in Wasm, (like stack canaries)
