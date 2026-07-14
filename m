From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] briefcase: init at 0.4.4
Date: Tue, 14 Jul 2026 16:29:26 +0000
Message-ID: <534663.c4971547345@nixpkgs.nixlore.dev>
In-Reply-To: <534663@nixpkgs.nixlore.dev>
References: <534663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534663#issuecomment-4971547345
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If they don't want to do that for some reason, I think we should be able to remove/loosen the bound in a `postPatch` step with `substituteInPlace`.

If v6 is not an issue, I say we relax the dependency now (`pythonRelaxDeps` mayhaps) and remove it when upstream allows it instead of waiting for a new release.
