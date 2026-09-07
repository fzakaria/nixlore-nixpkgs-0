From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] apache-airflow: 3.3.0 -> 3.3.1
Date: Mon, 07 Sep 2026 07:20:25 +0000
Message-ID: <560592.c5566677924@nixpkgs.nixlore.dev>
In-Reply-To: <560592@nixpkgs.nixlore.dev>
References: <560592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560592#issuecomment-5566677924
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @LeSuisse, AF uses strict dependencies upstream thus requires some patching to work against stable nixpkgs, this seems to be sufficient https://github.com/taranarmo/nixpkgs/commit/956a58c4e6d64340d20c4bf19c2f0f57887ef791, I don't have rights to push into the PR branch unfortunately.
