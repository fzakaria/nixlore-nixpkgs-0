From: "metaspartan" <metaspartan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mactop: 0.2.3 -> 2.0.5, migrate to metaspartan/mactop
Date: Tue, 23 Dec 2025 05:21:47 +0000
Message-ID: <473488.c3685152552@nixpkgs.nixlore.dev>
In-Reply-To: <473488@nixpkgs.nixlore.dev>
References: <473488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473488#issuecomment-3685152552
X-GitHub-Login: metaspartan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See [`pkgs/README.md`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md)
> 
> > Source-available software should be built from source where possible.
> 
> I find it unlikely that your program specifically depends on 1.25.4 and doesn't work with 1.25.5 ([golang/go@go1.25.4...go1.25.5](https://github.com/golang/go/compare/go1.25.4...go1.25.5)), but even if it is the case, requiring 1.25.5 is not sufficient grounds to using a pre-built version of the program in Nixpkgs.

Updated to build from source with a postpatch of 1.25.5 to 1.25.4 for now until fixed on repo. Thanks.
