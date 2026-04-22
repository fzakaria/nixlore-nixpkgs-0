From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: 1.28.3 -> 1.30.0
Date: Wed, 22 Apr 2026 08:30:11 +0000
Message-ID: <511564.c4294711149@nixpkgs.nixlore.dev>
In-Reply-To: <511564@nixpkgs.nixlore.dev>
References: <511564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511564#issuecomment-4294711149
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the PR to build it with `openssl_4_0`. `nginxMainline` is still built with our standard `openssl` for now, there are some compilation warnings when trying to build it with 4.0. It should not be a real issue anyway as nginx 1.31.x should be released soon(ish).
