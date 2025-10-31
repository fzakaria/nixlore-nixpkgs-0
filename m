From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] haskellPackages: stackage LTS 24.12 -> LTS 24.16
Date: Fri, 31 Oct 2025 11:45:39 +0000
Message-ID: <452254.c3472707599@nixpkgs.nixlore.dev>
In-Reply-To: <452254@nixpkgs.nixlore.dev>
References: <452254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452254#issuecomment-3472707599
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The number of File not found errors in Setup.hs is quite annoying at this point.

State for HLS: 9.4 needs the deprecation warning. 9.6 (possibly also 9.8) are broken because missing markdown-unlit (no clue yet what that’s about). I hopefully can look into that on the weekand.
