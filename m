From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] checkPhaseThreadLimitHook: rename from openmpCheckPhaseHook, set more thread env vars
Date: Thu, 09 Jul 2026 15:05:40 +0000
Message-ID: <539853.c4926534363@nixpkgs.nixlore.dev>
In-Reply-To: <539853@nixpkgs.nixlore.dev>
References: <539853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539853#issuecomment-4926534363
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test methodology:
- built `openblas`, checked log output for messages
- built `python3Packages.joblib` successfully (needed an escape hatch to pass check phase)
- confirmed environment of check processes of `python3Packages.pgmpy` using `ps aux | grep -i python | grep -i nixbld` and `cat /proc/<pid>/environ`
