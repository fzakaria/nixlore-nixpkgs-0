From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age: 1.3.2 -> 1.4.0
Date: Wed, 02 Dec 2026 14:37:41 +0000
Message-ID: <596128.c7348867353@nixpkgs.nixlore.dev>
In-Reply-To: <596128@nixpkgs.nixlore.dev>
References: <596128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596128#issuecomment-7348867353
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it should get release notes? This is a pretty major change. And `age-keygen` will not generate classical keys anymore unless explicitly passed `-pq=false`, per the updated [manpage](https://htmlpreview.github.io/?https://github.com/FiloSottile/age/blob/main/doc/age-keygen.1.html).

Hm, probably a good idea. Perhaps we should also reconsider whether to backport this due to potentially breaking stuff or whether we prioritize security here...
