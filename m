From: "t0yv0" <t0yv0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: sage-tests take too long to run (24+ hrs) on aarch64-darwin
Date: Thu, 30 Jul 2026 01:54:18 +0000
Message-ID: <545650.c5125441161@nixpkgs.nixlore.dev>
In-Reply-To: <545650@nixpkgs.nixlore.dev>
References: <545650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545650#issuecomment-5125441161
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking in on this hoping it got fixed with the latest merges. Alas we're not quite there, hydra is not green. I think progress has been made but now some of the tests are flaking up, same behavior I observe locally; I get failures sometimes that do not reproduce on the next run.

Looking at the last hydra job:

https://hydra.nixos.org/build/339927436/nixlog/3

This part is good:

```
================== 91 passed, 5 skipped in 558.37s (0:09:18) ===================
```

But there are a couple of failures some I have not seen before:

```

RuntimeError: ECL says: THROW: The catch MACSYMA-QUIT is undefined.
while evaluating #$load(to_poly_solve)$


```
