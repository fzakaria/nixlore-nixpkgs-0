From: "granars" <granars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_ollama-*_0.24.0_=E2=86=92_0.30.5?=
Date: Thu, 11 Jun 2026 13:40:46 +0000
Message-ID: <528493.c4681184048@nixpkgs.nixlore.dev>
In-Reply-To: <528493@nixpkgs.nixlore.dev>
References: <528493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528493#issuecomment-4681184048
X-GitHub-Login: granars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Did you find a fix for this?
> > My fix currently is using hombrew in nix-darwin:
> > `homebrew = {         brews = [             "ollama"         ];     };`
> 
> In the release notes of ollama 0.30.4 you can find `the llama.cpp backend can now use Metal GPU offload on Apple Silicon`, I guess that this now is responsible for the error as you now have to install the Metal framework to compile and I guess that nix-darwin don't use the XCode.app environment and the comand line tools don't have the Metal framework.

Ahh that would make some sense, thanks for the info
