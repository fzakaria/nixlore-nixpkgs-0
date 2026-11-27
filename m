From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: 9.12.5-rc4 -> 9.12.5-rc5
Date: Fri, 27 Nov 2026 23:43:56 +0000
Message-ID: <593520.c7230365692@nixpkgs.nixlore.dev>
In-Reply-To: <593520@nixpkgs.nixlore.dev>
References: <593520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593520#issuecomment-7230365692
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh? 
```
# We finally replace the original file.
mv '/nix/store/f1cg2gnwlwks9y1px7aybmn9r0151kbx-ghc-9.12.4.20261102/lib/ghc-9.12.4.20261118/lib/package.conf.d/haddock-api-2.32.0-c3dd.conf.copy.copy' '/nix/store/f1cg2gnwlwks9y1px7aybmn9r0151kbx-ghc-9.12.4.20261102/lib/ghc-9.12.4.20261118/lib/package.conf.d/haddock-api-2.32.0-c3dd.conf'
# Fix the mode, in case umask is set
chmod 644 '/nix/store/f1cg2gnwlwks9y1px7aybmn9r0151kbx-ghc-9.12.4.20261102/lib/ghc-9.12.4.20261118/lib/package.conf.d/haddock-api-2.32.0-c3dd.conf'
'/nix/store/f1cg2gnwlwks9y1px7aybmn9r0151kbx-ghc-9.12.4.20261102/lib/ghc-9.12.4.20261118/bin/ghc-pkg' --global-package-db "/nix/store/f1cg2gnwlwks9y1px7aybmn9r0151kbx-ghc-9.12.4.20261102/lib/ghc-9.12.4.20261118/lib/package.conf.d" recache
/build/ghc-9.12.4.20261102-source
ghc-settings-edit: /nix/store/f1cg2gnwlwks9y1px7aybmn9r0151kbx-ghc-9.12.4.20261102/lib/ghc-9.12.4.20261102/lib/settings: openFile: does not exist (No such file or directory)
HasCallStack backtrace:
  collectBacktraces, called at libraries/ghc-internal/src/GHC/Internal/Exception.hs:169:13 in ghc-internal:GHC.Internal.Exception
  toExceptionWithBacktrace, called at libraries/ghc-internal/src/GHC/Internal/IO.hs:260:11 in ghc-internal:GHC.Internal.IO
  throwIO, called at libraries/ghc-internal/src/GHC/Internal/IO/Exception.hs:315:19 in ghc-internal:GHC.Internal.IO.Exception
  ioException, called at libraries/ghc-internal/src/GHC/Internal/IO/Exception.hs:319:20 in ghc-internal:GHC.Internal.IO.Exception

error: builder for '/nix/store/vgmiz7y4c83m4ay05vzl7xr17fl4pvwp-ghc-9.12.4.20261102.drv' failed with exit code 1;
```
