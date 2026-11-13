From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuplot: enable bitmap terminals
Date: Fri, 13 Nov 2026 16:31:16 +0000
Message-ID: <535537.c6858858062@nixpkgs.nixlore.dev>
In-Reply-To: <535537@nixpkgs.nixlore.dev>
References: <535537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535537#issuecomment-6858858062
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason to have fewer options?

Many. Less options are foremost easier to maintain and reduce the complexity.

If most distros enable this per default, I see even less of a case to make this configurable. If it would draw in many/big dependencies we could think about it, but that is not the case.
