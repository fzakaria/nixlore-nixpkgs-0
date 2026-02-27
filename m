From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python!=3.13: new "missing dependencies" error on mulitple packages
Date: Fri, 27 Feb 2026 22:26:10 +0000
Message-ID: <494500.c3975482279@nixpkgs.nixlore.dev>
In-Reply-To: <494500@nixpkgs.nixlore.dev>
References: <494500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494500#issuecomment-3975482279
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3. would add maintenance burden and also doesn't explain why the check doesn't find the deps. I'm fine with it, I'm just saying it's a workaround and symptom of something.

I also don't mind converting `devpi-server` to a library and then adding a `toPythonApplication` in its place. It's just not technically a library and the other `devpi-*` packages are plugins for it. I also don't know how the conversion would work with the nixos and passthru tests it defines.

------

Edit:

@sarahec  If https://github.com/NixOS/nixpkgs/pull/495035/changes/6733ac8b14e753864cdc44b340c9490e29653fcc is what you meant and you're positive it will not impact nixos/passthru tests, then I'll finalize that PR. In any case, in this issue, we should focus on why the dependency check didn't fail for 3.13 and whether that should be looked into further. That's why I opened it.
