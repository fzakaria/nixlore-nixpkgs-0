From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: reduce src tarball size
Date: Tue, 11 Nov 2025 20:24:48 +0000
Message-ID: <460072.c3518617800@nixpkgs.nixlore.dev>
In-Reply-To: <460072@nixpkgs.nixlore.dev>
References: <460072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460072#issuecomment-3518617800
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `specified: sha256-UqdwZRJWMo2KTlZ1W3MnbXg1EhK/ifjQRciPcWiFYTk=`

That's still the old hash. 🤔

`master` currently specifies `sha256-00QqO7fVEg7vGtM/+69CEPfNKTm+P2uteoHKKVYwpoY=` for `v25.10.1.3832-stable`.

We did have issues with tarball reproducibility on darwin at one point (see e.g. #239791), but that was some time ago.
