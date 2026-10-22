From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ncps
Date: Thu, 22 Oct 2026 09:15:27 +0000
Message-ID: <574569.c6337187578@nixpkgs.nixlore.dev>
In-Reply-To: <574569@nixpkgs.nixlore.dev>
References: <574569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574569#issuecomment-6337187578
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still fails for me:

```
ncps> buildPhase completed in 3 minutes 33 seconds
ncps> Running phase: checkPhase
ncps> ?         github.com/kalbasit/ncps/ent/enttest    [no test files]
ncps> FATAL: ThreadSanitizer: unsupported VMA range
ncps> FATAL: Found 47 - Supported 48
ncps> FAIL      github.com/kalbasit/ncps/migrations     0.008s
ncps> FAIL
error: builder for '/nix/store/1n92fl10pi2xpx573xh7hcyz2xisilvq-ncps-0.10.1.drv' failed with exit code 1
```
