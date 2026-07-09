From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] checkPhaseThreadLimitHook: rename from openmpCheckPhaseHook, set more thread env vars
Date: Thu, 09 Jul 2026 08:46:26 +0000
Message-ID: <539853.c4923272956@nixpkgs.nixlore.dev>
In-Reply-To: <539853@nixpkgs.nixlore.dev>
References: <539853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539853#issuecomment-4923272956
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is still more things to do. Just got a scary check fail on `joblib` (seems like it is expecting to have its own control over thread variables in checks?). Also needs a log line about the hook taking effect, as well as maybe an escape hatch and a global default. I don't want to go back to this *again* soon.
