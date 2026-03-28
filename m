From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: build with -fzero-init-padding-bits=unions
Date: Sat, 28 Mar 2026 13:59:30 +0000
Message-ID: <504318.r4025606978@nixpkgs.nixlore.dev>
In-Reply-To: <504318@nixpkgs.nixlore.dev>
References: <504318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504318#pullrequestreview-4025606978
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sounds good to me until upstream figures it out.

_Clang builds remain unaddressed, and our default version wouldn't recognize this particular flag, but perhaps they do zero by default._

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
