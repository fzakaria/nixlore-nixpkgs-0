From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-authentication-service: 1.28.0 -> 1.29.0
Date: Fri, 13 Nov 2026 22:19:39 +0000
Message-ID: <587740.c6866328559@nixpkgs.nixlore.dev>
In-Reply-To: <587740@nixpkgs.nixlore.dev>
References: <587740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587740#issuecomment-6866328559
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another platform specific hash mismatch:

```
  error: hash mismatch in fixed-output derivation '/nix/store/hrcdnwzagkcnfmp612r3fhk2slcljp1l-matrix-authentication-service-pnpm-deps.drv':
           specified: sha256-G0Joi6zzwO9E3R/GhA6f6db50jkf67g1xqjdn8OV+FA=
              got:    sha256-7my9bq8cOSAQV56nIM02eQufK2qUnNKyC1os/rtnWDc=
```
