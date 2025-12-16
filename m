From: "xvzc" <xvzc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spoofdpi: 0.12.0 -> 1.2.0
Date: Tue, 16 Dec 2025 12:15:27 +0000
Message-ID: <471328.c3660227540@nixpkgs.nixlore.dev>
In-Reply-To: <471328@nixpkgs.nixlore.dev>
References: <471328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471328#issuecomment-3660227540
X-GitHub-Login: xvzc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@s0me1newithhand7s  I sincerely apologize for bothering you, but could you please do me a huge favor and add these `ldflags`? It's just to make sure `spoofdpi -v` outputs the correct version string.

```nix
ldflags = [
  "-s"
  "-w"
  "-X main.version=${finalAttrs.version}"
  "-X main.build=nixpkgs"
];
```
