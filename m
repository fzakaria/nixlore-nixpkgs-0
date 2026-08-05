From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.auto-accent-colour: fix gjs runtime path
Date: Wed, 05 Aug 2026 22:14:06 +0000
Message-ID: <548346.r4869254146@nixpkgs.nixlore.dev>
In-Reply-To: <548346@nixpkgs.nixlore.dev>
References: <548346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548346#pullrequestreview-4869254146
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that both `gnomeExtensions.auto-accent-colour` and `nixosTests.gnome-extensions` build on `x86_64-linux`
- Reproduced the error and verified that the proposed change fixes it on `x86_64-linux`
- Verified that the automatic changing of the accent color triggered via background change works as expected on `x86_64-linux`

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
