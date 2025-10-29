From: "yellowhat" <yellowhat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubernetes: invalid IPv6 host
Date: Wed, 29 Oct 2025 11:57:53 +0000
Message-ID: <456143.c3461145442@nixpkgs.nixlore.dev>
In-Reply-To: <456143@nixpkgs.nixlore.dev>
References: <456143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456143#issuecomment-3461145442
X-GitHub-Login: yellowhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, are there any test for the `services.kubernetes` that would have caught this regressions?

(I am assuming that an update to `go` triggers a rebuild of `kubernetes` packages)
