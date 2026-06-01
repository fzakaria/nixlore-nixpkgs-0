From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] biff: rename to bttf, init at 0.1.4
Date: Mon, 01 Jun 2026 20:15:37 +0000
Message-ID: <525261.r4404353363@nixpkgs.nixlore.dev>
In-Reply-To: <525261@nixpkgs.nixlore.dev>
References: <525261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525261#pullrequestreview-4404353363
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The package itself looks good to me. Tested the build and functionality locally. 
Keep in mind that adding `passthru.updateScript` actually slows down updates made by `r-ryantm`, as it will have to go through the ~8 days cycle. Not adding it will make `r-ryantm` use its own which is much faster.
If the author doesn't want to drop the package, that's totally fine. Those sorts of things can always be done later, no need to rush them in my opinion.

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
