From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coqPackages scope issue
Date: Mon, 01 Sep 2025 08:09:34 +0000
Message-ID: <438149.c3241322408@nixpkgs.nixlore.dev>
In-Reply-To: <438149@nixpkgs.nixlore.dev>
References: <438149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438149#issuecomment-3241322408
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't it just that the packages that appear under `coqPackages.coqPackages` but not under `coqPackages` are the ones that are marked as broken because no compatible version exists for the current version of Coq/Rocq?

Maybe the bug is just that this `coqPackages` attribute should be cleaned up from the `coqPackages` set (I haven't checked if it was indeed the case before).

WDYT @CohenCyril @proux01 @vbgl?
