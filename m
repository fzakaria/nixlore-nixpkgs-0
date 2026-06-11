From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: place globals first in rendered config
Date: Thu, 11 Jun 2026 21:05:24 +0000
Message-ID: <526068.c4685073672@nixpkgs.nixlore.dev>
In-Reply-To: <526068@nixpkgs.nixlore.dev>
References: <526068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526068#issuecomment-4685073672
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think changing the conditional to `((primitives != [ ] || v == [ ]) && v != null)` matches the intent behind your comment better (and it fixes empty lists resulting in a line with just `key = `)
please do sanity check though :sweat_smile:
