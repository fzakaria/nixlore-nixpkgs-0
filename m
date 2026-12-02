From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_18.bcachefs
Date: Wed, 02 Dec 2026 14:55:28 +0000
Message-ID: <591440.c7349373370@nixpkgs.nixlore.dev>
In-Reply-To: <591440@nixpkgs.nixlore.dev>
References: <591440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591440#issuecomment-7349373370
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Seems to be fixed with linux 6.18.66.
> 
> I get a different error with 6.18.66:
> 
> ```
> kernel version is 6.18.66
> cat: updates/scap.ko.cer: No such file or directory
> ```

That's due to https://github.com/NixOS/nixpkgs/issues/575192.
