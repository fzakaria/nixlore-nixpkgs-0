From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wannier90: relax numerical thresholds
Date: Thu, 22 Jan 2026 19:10:38 +0000
Message-ID: <481917.c3786210805@nixpkgs.nixlore.dev>
In-Reply-To: <481917@nixpkgs.nixlore.dev>
References: <481917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481917#issuecomment-3786210805
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That, unfortunately, does not solve the problem in NixOS-QChem.
```
tests/testpostw90_si_geninterp_wsdistance - silicon.win: **FAILED**.
bandkptz
    ERROR: relative error inf greater than 5.00e-06. (Test: 3.923941084e-17.  Benchmark: 0.0.)
```

I would suggest not to modify it here in nixpkgs, but just turn off the tests completetly in NixOS-QChem.
