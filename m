From: "Jo-Blade" <Jo-Blade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.ppx_windtrap: init at 0.1.0; ocamlPackages.{matrix,mosaic,toffee}: init at 0.1.0; ocamlPackages.k7: init at 0.9.0; ocamlPackages.{console,console-eio}: init at 0.9.0
Date: Thu, 05 Nov 2026 16:39:38 +0000
Message-ID: <583240.c6663571661@nixpkgs.nixlore.dev>
In-Reply-To: <583240@nixpkgs.nixlore.dev>
References: <583240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583240#issuecomment-6663571661
X-GitHub-Login: Jo-Blade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey! I see that "dontDetectOcamlConflicts = true" is set 3 times in this pull request. It would be the only module that uses this parameter from what I see. So, I suppose we can find a way to avoid it.
I think you got the same issue as me when working on raven (#533334), the workaround was this -> #290291 

Example: https://github.com/NixOS/nixpkgs/pull/533334/changes#diff-4e7fb1d8ed4367eda12e7dd7191e3fa2559c54568917bf75ad317277ebf22c22R35
