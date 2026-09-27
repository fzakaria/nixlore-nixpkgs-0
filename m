From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libcap: use finalAttrs, fix license
Date: Sun, 27 Sep 2026 20:48:49 +0000
Message-ID: <567615.r5332022425@nixpkgs.nixlore.dev>
In-Reply-To: <567615@nixpkgs.nixlore.dev>
References: <567615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567615#pullrequestreview-5332022425
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me, CPE check out, see here for example: https://nvd.nist.gov/products/cpe/detail/06F8904A-A292-4F91-8444-D9E04271AB0D
Evaled CPE: 
```
$ nix-instantiate --eval --raw -A libcap.meta.identifiers.cpe
cpe:2.3:a:libcap_project:libcap:2.78:*:*:*:*:*:*:*
```

Reviewed-by: hesiod <hesiod@users.noreply.github.com>
