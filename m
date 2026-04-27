From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] apache-airflow: 3.1.7 - > 3.2.1
Date: Mon, 27 Apr 2026 08:47:49 +0000
Message-ID: <511550.c4325512815@nixpkgs.nixlore.dev>
In-Reply-To: <511550@nixpkgs.nixlore.dev>
References: <511550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511550#issuecomment-4325512815
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt can you maybe take a look, it fixes bunch of security issues found in outdated airflow (2 new today). The binary worked okay on a shallow check before I dropped fastapi update and rebased on fresh staging.
