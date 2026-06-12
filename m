From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kafka-python: re-init at 2.3.2
Date: Fri, 12 Jun 2026 18:13:51 +0000
Message-ID: <441688.c4694021948@nixpkgs.nixlore.dev>
In-Reply-To: <441688@nixpkgs.nixlore.dev>
References: <441688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441688#issuecomment-4694021948
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `ImportError: cannot import name 'NoBrokersAvailable' from 'kafka.errors'`

I don't think pytest-kafka is compatible with kafka-python 3.0.0 yet, so let's stay on 2.3.2 for now.
But pytest-kafka isn't maintained anyway, so we should try to drop the package. See also

* https://github.com/karolinepauls/pytest-kafka/pull/1

cc @drupol who's the maintainer of swh-export, the only package using pytest-kafka
