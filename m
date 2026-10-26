From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-lc: various cleanups
Date: Mon, 26 Oct 2026 12:35:27 +0000
Message-ID: <574925.c6416132465@nixpkgs.nixlore.dev>
In-Reply-To: <574925@nixpkgs.nixlore.dev>
References: <574925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574925#issuecomment-6416132465
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@whispersofthedawn is the "OR" intentional? Apparently it does not work

```
    license =
      with lib.licenses;
      OR [
        asl20
        isc
      ];
```
