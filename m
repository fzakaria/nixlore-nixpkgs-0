From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpmml-statsmodels: init at 1.3.13
Date: Sun, 12 Jul 2026 18:53:29 +0000
Message-ID: <495154.c4952358215@nixpkgs.nixlore.dev>
In-Reply-To: <495154@nixpkgs.nixlore.dev>
References: <495154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495154#issuecomment-4952358215
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The maven deps are still drifting, trying to rebuild it a couple hours after the last commit and getting

```
error: hash mismatch in fixed-output derivation '/nix/store/1ylil33apbw2g6wihp4671fkv9dp8rwh-maven-deps-jpmml-statsmodels-1.3.13.drv':
         specified: sha256-Q0b45RdpdVfaLe+LdIKbvey/wGX/DYVGJWuL/L0d5Ag=
            got:    sha256-6Dd3JFJSoYNn9i+jsb9yDLLnAqWS0oeHXGx/Xll5cBo=
```

i'll investigate
