From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: move throws to aliases
Date: Sat, 19 Jul 2025 20:38:56 +0000
Message-ID: <426639.c3092560239@nixpkgs.nixlore.dev>
In-Reply-To: <426639@nixpkgs.nixlore.dev>
References: <426639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426639#issuecomment-3092560239
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the commit message says: When I try to eval them, I get this error:

```
the required ROCm 5.7 version for magma 2.6.2 has been removed
```

Thus, my understanding is that they are already dead effectively, since ROCm 5.7 was removed. Thus, I just turn them into aliases - they already throw anyway.

Is my understanding wrong? Can these still be sensibly used?
