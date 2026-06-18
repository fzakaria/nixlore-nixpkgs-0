From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: add darwin platform
Date: Thu, 18 Jun 2026 14:08:29 +0000
Message-ID: <532747.c4742788823@nixpkgs.nixlore.dev>
In-Reply-To: <532747@nixpkgs.nixlore.dev>
References: <532747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532747#issuecomment-4742788823
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took the liberty to for a bit more clean-up of the package, e.g. run the tests in the `checkPhase` so that on darwin the linked library paths can be fixed. Otherwise the `run_tests` binary aborts as it is unable to resolve the libvamp dylibs.

Kindly requesting re-review from @magnetophon and @ryand56.
