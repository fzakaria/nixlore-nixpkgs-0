From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Java LTS branches
Date: Sun, 21 Sep 2025 19:53:36 +0000
Message-ID: <445019.c3316226311@nixpkgs.nixlore.dev>
In-Reply-To: <445019@nixpkgs.nixlore.dev>
References: <445019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445019#issuecomment-3316226311
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What are you asking for exactly? We have `jdk{21,17,11,8}`, `temurin-{,jre-}bin-{21,17,11,8}`.
>
> Temurin and jdk are not branched (there are no explicit temurin-21 and jdk-21 packages)

They definitely exist.
```
$ nix repl -f '<nixpkgs>'
Loading installable ''...
Added 23492 variables.

nix-repl> jdk21
«derivation /nix/store/47vzy8p7cx5qiqqqncylhwwlm4hjvkf2-openjdk-21.0.8+9.drv»
nix-repl> temurin-bin-21
«derivation /nix/store/5hcvpawk91vqi37b3asn3qq2jwhm3ayd-temurin-bin-21.0.7.drv»
```
> and graalvm-oracle-21 is completely absent.

True, there's -17 and -25 but not -21.

> > Also we don't really accept packaging request issues - if you want to package something yourself and maintain, you're welcome to send a PR instead.
>
> Well, I will do it, its just usually expected to create an issue before sending PR to not waste time if those changes are not needed.

Not in nixpkgs necessarily. When it comes to new packages, as long as you're not introducing packages with security issues or any other significant maintenance effort to nixpkgs, PRs are welcome.

> I cant find it in search.nixos.org and assume the search is exhaustive

Nope, the search is not exhaustive.
