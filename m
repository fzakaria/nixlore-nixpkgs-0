From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lk-jwt-service: add fullAccessHomeservers option
Date: Thu, 03 Dec 2026 00:31:00 +0000
Message-ID: <576264.c7363279845@nixpkgs.nixlore.dev>
In-Reply-To: <576264@nixpkgs.nixlore.dev>
References: <576264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576264#issuecomment-7363279845
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/element-hq/lk-jwt-service/pull/279 (unreleased), `LIVEKIT_FULL_ACCESS_HOMESERVERS` no longer exists. Not sure if this is worth it to backport to 26.11, which I guess wont be getting the new release due to breaking changes, but I guess it's not going to be useful for very long for unstable.
