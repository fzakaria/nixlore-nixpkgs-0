From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: hide rhino behind withJava option
Date: Tue, 04 Nov 2025 15:17:40 +0000
Message-ID: <457932.c3486513339@nixpkgs.nixlore.dev>
In-Reply-To: <457932@nixpkgs.nixlore.dev>
References: <457932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457932#issuecomment-3486513339
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding the comment: if we exclude the Java deps, is libreoffice clean of non-source items 

Let's start with simple things — have you tried dropping `unowinreg.dll` in `default.nix` and building? I haven't kept up whether it is still build-relevant. Hopefully it is not used meaningfully at least on non-Windows…

> can sourceProvenance be dependent on the withJava flag?

I don't see why not, we have configuration-dependent meta from time to time
