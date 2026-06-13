From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_19: init at 19beta1
Date: Sat, 13 Jun 2026 09:39:59 +0000
Message-ID: <531301.c4698153423@nixpkgs.nixlore.dev>
In-Reply-To: <531301@nixpkgs.nixlore.dev>
References: <531301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531301#issuecomment-4698153423
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-vet` fails with:

```
- Attribute `pkgs.postgresql_19_jit` is a new package with `strictDeps` unset or set to `false`.
```

That's the wrapper, which is just a `buildEnv`, so none of our business. The postgresql package itself has `strictDeps` set.
