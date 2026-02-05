From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rollo-printer: init at 1.8.4
Date: Thu, 05 Feb 2026 16:13:01 +0000
Message-ID: <464258.c3854665543@nixpkgs.nixlore.dev>
In-Reply-To: <464258@nixpkgs.nixlore.dev>
References: <464258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464258#issuecomment-3854665543
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a look at their `Makefile`.  This works for me (I didn't test the result, however):

```nix
makeFlags = [
  "CUPS_DATADIR=${placeholder "out"}/share/cups"
  "CUPS_SERVERBIN=${placeholder "out"}/lib/cups"
];
```
