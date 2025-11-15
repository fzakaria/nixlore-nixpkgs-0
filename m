From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SBCL: Please retain the version
Date: Sat, 15 Nov 2025 09:42:27 +0000
Message-ID: <461856.c3536259841@nixpkgs.nixlore.dev>
In-Reply-To: <461856@nixpkgs.nixlore.dev>
References: <461856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461856#issuecomment-3536259841
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The context is important -

https://github.com/NixOS/nixpkgs/blob/50f126198cc4c667a968d5fcd53108b6422fd110/pkgs/development/compilers/sbcl/default.nix#L217-L220

Also:

```
$ nix run nixpkgs#sbcl -- --noinform --eval '(format t "~a~%" (lisp-implementation-version))' --quit
2.5.9
```

I think this is a non-issue for the release.
