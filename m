From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimir: 2.17.2 -> 3.0.0
Date: Sat, 01 Nov 2025 01:13:11 +0000
Message-ID: <457277.c3475339341@nixpkgs.nixlore.dev>
In-Reply-To: <457277@nixpkgs.nixlore.dev>
References: <457277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457277#issuecomment-3475339341
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kafka ingestion is introduced but not enabled by default. They do label it the recommended “ingest storage” moving forward though. https://grafana.com/docs/mimir/latest/configure/configure-kafka-backend/

Also the tests did pass when run, and they do a simple end to end test of a Prometheus metric. 

I’m not sure about the nixpkgs Kafka support, but if someone is motivated it could be helpful to validate the kafka config with a nixos test. Personally I’ll switch before adding Kafka to mimir.
