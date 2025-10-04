From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: add secretSettings option
Date: Sat, 04 Oct 2025 16:00:08 +0000
Message-ID: <448238.c3368376986@nixpkgs.nixlore.dev>
In-Reply-To: <448238@nixpkgs.nixlore.dev>
References: <448238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448238#issuecomment-3368376986
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm very happy with how easy this now is:
```nix
secretSettings.oauth.clientSecret = "/path/to/secret";
```
No need to put placeholder values in `settings` first.
