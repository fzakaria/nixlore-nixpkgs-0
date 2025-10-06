From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsStatic.openssh ( libredirect is not available on static builds.)
Date: Mon, 06 Oct 2025 00:22:26 +0000
Message-ID: <445548.c3369555388@nixpkgs.nixlore.dev>
In-Reply-To: <445548@nixpkgs.nixlore.dev>
References: <445548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445548#issuecomment-3369555388
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When removing PAM:

```
openssh> checking for x86_64-unknown-linux-musl-cc... x86_64-unknown-linux-musl-gcc                                                                                                                                                                                                                           
openssh> checking whether the C compiler works... no                       
```

Uh oh....
