From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/overlays: mention that final/prev are used
Date: Wed, 03 Sep 2025 19:57:35 +0000
Message-ID: <439953.c3250581029@nixpkgs.nixlore.dev>
In-Reply-To: <439953@nixpkgs.nixlore.dev>
References: <439953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439953#issuecomment-3250581029
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Line based counting:

```
% rg -w 'self' | wc -l
23061
% rg -w 'super' | wc -l
3677
% rg -w 'final' | wc -l
1179
% rg -w 'prev' | wc -l
628
```

File base counting:

```
% rg -cw self | wc -l
1265
% rg -cw super | wc -l
354
% rg -cw final | wc -l
432
% rg -cw prev | wc -l
164
```

I guess we should still keep self/super.
