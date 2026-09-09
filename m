From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apache Airflow: Connection Secrets not masked in UI when Connection are added via Airflow cli
Date: Wed, 09 Sep 2026 00:16:59 +0000
Message-ID: <494713.c5593768946@nixpkgs.nixlore.dev>
In-Reply-To: <494713@nixpkgs.nixlore.dev>
References: <494713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494713#issuecomment-5593768946
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is fixed in `apache-airflow` 2.11.1 and the latest bumps are to 3.3.1 by bcdfa8feb2a6 on master and 3.3.0 by 92387b86a5fb on release-26.05, both in the channels now, so closing this (also this was filed against nixos-25.11 which is EOL now). reopen if i've missed something
