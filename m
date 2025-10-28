From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: llvm.dev
Date: Tue, 28 Oct 2025 15:55:43 +0000
Message-ID: <456247.c3457217635@nixpkgs.nixlore.dev>
In-Reply-To: <456247@nixpkgs.nixlore.dev>
References: <456247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456247#issuecomment-3457217635
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is upstream aware of this yet? From a glancy query it doesn't look like it: https://github.com/llvm/llvm-project/issues?q=is%3Aissue%20is%3Aopen%20(non%20reproducible%20OR%20irreproducible%20OR%20unreproducible)%20builds

I didn't see it, but I also didn't feel confident enough to report it there yet, as I'm not sure we're supposed to be passing machine-specific input to `-DLLVM_LIT_ARGS` ;)
