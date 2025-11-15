From: "aadcg" <aadcg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SBCL: Please retain the version
Date: Sat, 15 Nov 2025 09:54:34 +0000
Message-ID: <461856.c3536268757@nixpkgs.nixlore.dev>
In-Reply-To: <461856@nixpkgs.nixlore.dev>
References: <461856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461856#issuecomment-3536268757
X-GitHub-Login: aadcg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also:
> 
> ```
> $ nix run nixpkgs#sbcl -- --noinform --eval '(format t "~a~%" (lisp-implementation-version))' --quit
> 2.5.9
> ```
> 
> I think this is a non-issue for the release.

That's the output from the unstable branch, correct? Why is it borked in version 25.05?
