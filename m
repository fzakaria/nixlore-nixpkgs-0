From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildVscode: add extraPostPatch argument
Date: Thu, 03 Dec 2026 01:51:51 +0000
Message-ID: <591002.c7364820450@nixpkgs.nixlore.dev>
In-Reply-To: <591002@nixpkgs.nixlore.dev>
References: <591002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591002#issuecomment-7364820450
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @JohnRTitor maybe when you have some time you could look into this, to see if this would be worth adding. Currently the Antigravity Agent does not work when you use the non-fhs version of Antigravity IDE. We were hoping that the variables in this PR could be added, so that then we could add the patch found in: #589441. Thanks in advance :)
> 
> This looks like it could be handled with `overrideAttrs` in the `antigravity-ide` derivation instead.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#overrideattrs-and-overridepythonattrs
