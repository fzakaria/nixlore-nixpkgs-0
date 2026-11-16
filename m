From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apostrophe: 3.4 -> 3.5
Date: Mon, 16 Nov 2026 07:32:47 +0000
Message-ID: <576276.c6910307154@nixpkgs.nixlore.dev>
In-Reply-To: <576276@nixpkgs.nixlore.dev>
References: <576276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576276#issuecomment-6910307154
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HTML working now, does load mathjax from CDN tho…

PDF still broken, as it was in earlier versions, get this error now:

```
Pandoc died with exitcode "1" during conversion: pandoc: Uncaught exception ghc-internal:GHC.Internal.IO.Exception.IOException:

./media-0e78cfb4da408d35: createDirectory: permission denied (Permission denied)

HasCallStack backtrace:
  ioError, called at ./System/IO/Temp.hs:186:45 in temporary-1.3-ANEHVvW0mNaJPOkPSt4R73:System.IO.Temp
```

Hmpf.
