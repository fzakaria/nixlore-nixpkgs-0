From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swi-prolog: 9.2.9 -> 10.0.2
Date: Sat, 31 Jan 2026 14:17:35 +0000
Message-ID: <484079.c3828604941@nixpkgs.nixlore.dev>
In-Reply-To: <484079@nixpkgs.nixlore.dev>
References: <484079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484079#issuecomment-3828604941
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matko I couldn't reproduce your error but there was a different issue with darwin that I fixed.

Regarding the `terminusdb` failure it seems to be a matter of applying https://github.com/terminusdb-labs/swipl-rs/pull/60, I'll try looking into it later.
