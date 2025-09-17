From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: use full grep path
Date: Wed, 17 Sep 2025 12:52:42 +0000
Message-ID: <443167.c3302852897@nixpkgs.nixlore.dev>
In-Reply-To: <443167@nixpkgs.nixlore.dev>
References: <443167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443167#issuecomment-3302852897
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (...) is doing what is intended. As far as I can tell settings.capi.credentialsFile defaults to null so if you don't set a value for settings.capi.credentialsFile then the derivation fails to build because of the null setting and you never get to the point where the runtime could check whether the file is empty.

Did you accidentally copy+pasted the wrong line? Because the part which you sent doesn't contain `capi`.
