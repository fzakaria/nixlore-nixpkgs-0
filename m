From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] python3Packages.openai: 2.53.0 -> 3.14.1
Date: Sun, 20 Sep 2026 10:08:12 +0000
Message-ID: <564353.c5749137599@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353#issuecomment-5749137599
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tbenst would you mind taking a look at the MLflow failures here? "mlflow", "mlflow-skinny", "mlflow-tracing", and "mlflow-server" are all failing in the staging rebuild for both Python 3.13/3.14.

There are 228 failures overall, but a large portion seems to be in the Python ML/LLM dependency graph, so I'm wondering if there are only a few root failures causing most of the downstream breakage.

@GaetanLepage you may also have some context from the Python/OpenAI side of this PR.
