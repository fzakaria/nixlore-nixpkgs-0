From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnutls: gnutls: denial of service via dtls packet reordering vulnerability
Date: Tue, 19 May 2026 09:51:04 +0000
Message-ID: <521886.c4486548834@nixpkgs.nixlore.dev>
In-Reply-To: <521886@nixpkgs.nixlore.dev>
References: <521886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521886#issuecomment-4486548834
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by https://github.com/NixOS/nixpkgs/pull/515016 + backport https://github.com/NixOS/nixpkgs/pull/516386

It just takes some time to bubble through `staging*`.
