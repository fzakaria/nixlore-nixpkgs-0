From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libsoup: out-of-bounds read in libsoup handle_partial_get() leading to heap information disclosure
Date: Fri, 13 Mar 2026 00:27:11 +0000
Message-ID: <490700.c4051311573@nixpkgs.nixlore.dev>
In-Reply-To: <490700@nixpkgs.nixlore.dev>
References: <490700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490700#issuecomment-4051311573
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unstable: fixed by https://github.com/NixOS/nixpkgs/pull/492048
stable: fixed by https://github.com/NixOS/nixpkgs/pull/493578
