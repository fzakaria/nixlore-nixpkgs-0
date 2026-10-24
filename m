From: "sh4k095" <sh4k095@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxedo-drivers: 4.20.1 -> 4.25.0
Date: Sat, 24 Oct 2026 10:48:02 +0000
Message-ID: <577948.c6383285024@nixpkgs.nixlore.dev>
In-Reply-To: <577948@nixpkgs.nixlore.dev>
References: <577948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577948#issuecomment-6383285024
X-GitHub-Login: sh4k095
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this would fix build failure of latest `tuxedo-drivers` after [#571181](https://github.com/NixOS/nixpkgs/pull/571181) was merged:

```
> /nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20/bin/bash: -c: line 1: syntax error near unexpected token `('
```

(referencing `cmd_sign=…/kmodigest$(space)$@`). When will this be merged? :slightly_smiling_face:
