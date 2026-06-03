From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] apache-airflow: 3.2.1 -> 3.2.2
Date: Wed, 03 Jun 2026 10:02:00 +0000
Message-ID: <527488.c4611168423@nixpkgs.nixlore.dev>
In-Reply-To: <527488@nixpkgs.nixlore.dev>
References: <527488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527488#issuecomment-4611168423
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason on darwin frontend components build process tried to access `localhost`, seems like it requires something like `__darwinAllowLocalNetworking = true` for Dawin
