From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.control: 4.2.2 -> 4.2.3
Date: Sat, 01 Aug 2026 22:10:18 +0000
Message-ID: <548227.r4835892261@nixpkgs.nixlore.dev>
In-Reply-To: <548227@nixpkgs.nixlore.dev>
References: <548227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548227#pullrequestreview-4835892261
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

passthru tests seem to fail because of XFAIL?

```
Failure Summary:

  ...0-env/share/octave/octave_packages/control-4.2.3/ltimodels.m  pass   33/43
                                                    (reported bug) XFAIL  10

Summary:

  PASS                              389
  FAIL                                0
  XFAIL (reported bug)               10

See the file fntests.log for additional details.

XFAIL items are known bugs or expected failures.
Bug report numbers may be found in the log file:
fntests.log
Please help improve Octave by contributing fixes for them.
```

Reviewed-by: ravenjoad <ravenjoad@users.noreply.github.com>
