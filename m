From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetube: 0.23.12 -> 0.23.12-unstable-2025-12-13
Date: Tue, 16 Dec 2025 08:27:44 +0000
Message-ID: <470386.c3659366806@nixpkgs.nixlore.dev>
In-Reply-To: <470386@nixpkgs.nixlore.dev>
References: <470386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470386#issuecomment-3659366806
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I got this building on `x86_64-linux` by changing the `postUnpack` stage to symlink/copy to `source/electron-dist` rather than just `electron-dist`, e.g.: `ln -s ${electron.dist} source/electron-dist`
> 
> I imagine the Darwin condition needs similar changes but I'm not able to test that one.

Thank you, works for me and seems to resolve #469495. Export is working for me.

Now we just need someone to test whether we need to apply the same change to darwin.
