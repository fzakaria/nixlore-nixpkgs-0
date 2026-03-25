From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Wed, 25 Mar 2026 23:02:58 +0000
Message-ID: <446307.c4130383587@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4130383587
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

but other than that: Which shell are you using? Because the bash auto completion works fine.

Also regarding the password-requirement for `cscli`: I don't think this is bad. I'd say `crowdsec` should be gated since it's an important tool in the system. If any user can simply change it's behaviour with `cscli`, `crowdsec` can become useless.
