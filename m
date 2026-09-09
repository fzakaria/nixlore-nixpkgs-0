From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apache Airflow: Secrets from Airflow config file logged in plain text in DAG run logs UI
Date: Wed, 09 Sep 2026 00:29:40 +0000
Message-ID: <509909.c5593885052@nixpkgs.nixlore.dev>
In-Reply-To: <509909@nixpkgs.nixlore.dev>
References: <509909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509909#issuecomment-5593885052
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is fixed in `apache-airflow` 3.2.0 and the latest bumps are to 3.3.1 by bcdfa8feb2a6 on master and 3.3.0 by 92387b86a5fb on release-26.05, both in the channels now, so closing this (also this was filed against nixos-25.11 which is EOL now). reopen if i've missed something
