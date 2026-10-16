From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rea: init at 6.5.0
Date: Fri, 16 Oct 2026 01:18:23 +0000
Message-ID: <574658.c6205817015@nixpkgs.nixlore.dev>
In-Reply-To: <574658@nixpkgs.nixlore.dev>
References: <574658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574658#issuecomment-6205817015
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a transient failure. From the log:
```
       Last 4 log lines:
       > - Attribute `rea` is a new package with `__structuredAttrs` unset or set to `false`.
       >   Please enable `__structuredAttrs = true;` in pkgs/by-name/re/rea/package.nix.
       >  (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166)
       > This PR introduces additional instances of discouraged patterns as listed above. Please fix them before merging.
```
