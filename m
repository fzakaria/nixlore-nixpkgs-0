From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: remove functor.wrapped after deprecation phase
Date: Thu, 16 Apr 2026 21:57:53 +0000
Message-ID: <510713.c4263679174@nixpkgs.nixlore.dev>
In-Reply-To: <510713@nixpkgs.nixlore.dev>
References: <510713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510713#issuecomment-4263679174
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS toplevel comparison:

  * envs.bytes               56,376,936  →   56,201,600     -0.3%
  * envs.elements             4,154,258  →    4,138,597     -0.4%
  * envs.number               2,892,859  →    2,886,603     -0.2%
  * gc.totalBytes           366,542,128  →  364,706,896     -0.5%
  * nrAvoided                 3,088,340  →    3,081,129     -0.2%
  * nrExprs                   1,455,438  →    1,455,299     -0.0%
  * nrFunctionCalls           2,503,419  →    2,497,175     -0.2%
  * nrLookups                 1,688,869  →    1,671,118     -1.1%
  * nrOpUpdateValuesCopied    5,046,391  →    5,036,730     -0.2%
  * nrOpUpdates                 357,767  →      345,123     -3.5%
  * nrThunks                  3,922,379  →    3,891,508     -0.8%
  * sets.bytes              162,000,496  →  160,957,680     -0.6%
  * sets.elements             8,879,803  →    8,845,977     -0.4%
  * sets.number                 830,152  →      809,252     -2.5%
  * symbols.bytes             1,102,874  →    1,102,730     -0.0%
  * symbols.number               96,167  →       96,159     -0.0%
  * values.bytes            100,250,096  →   99,756,160     -0.5%
  * values.number             6,265,631  →    6,234,760     -0.5%
