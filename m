From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.confluent-kafka: 2.13.0 -> 2.15.0
Date: Mon, 27 Jul 2026 14:31:16 +0000
Message-ID: <545857.c5092637390@nixpkgs.nixlore.dev>
In-Reply-To: <545857@nixpkgs.nixlore.dev>
References: <545857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545857#issuecomment-5092637390
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

celery-redbeat is failing to build on hydra
https://hydra.nixos.org/build/339269092
and error seems to stay the same. no regression here.

weblate is succeding to build on hydra
https://hydra.nixos.org/build/339269742
so might be a regression. I will have a look.

hydra does not try to build restate and materialize. Also have a look.

---

weblate builds fine (see below) my machine could not handle that concurrent rebuilds it seems.
materialize is failing to build on master (panics during build) so no regression.
restate is failing to build on master (timeout) so no regression.

master here is acc5fb904035c2c354774d9580ce8ef03308c548 which above nixpkgs-review was merged onto.
