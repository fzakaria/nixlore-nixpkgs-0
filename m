From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] preflight: init at 1.2.0
Date: Wed, 10 Jun 2026 18:26:04 +0000
Message-ID: <522441.c4673185475@nixpkgs.nixlore.dev>
In-Reply-To: <522441@nixpkgs.nixlore.dev>
References: <522441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522441#issuecomment-4673185475
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not quite why the PR requested a review from me. Anyways, I'd suggest taking another look at the wrapGApps documentation, there's quite a few edge cases documented there.

Apologies for the ping, moving it back to draft for now while I figure this out.

Is there something in the docs you're specifically referring to? Everything I've found including just reading `wrap-gapps-hook.sh` seems to indicate it should just apply to any executable in `$out/bin` but that is not happening.
