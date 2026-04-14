From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] websocat: 1.14.0 -> 1.14.1, adopt
Date: Tue, 14 Apr 2026 12:08:43 +0000
Message-ID: <504808.c4243742936@nixpkgs.nixlore.dev>
In-Reply-To: <504808@nixpkgs.nixlore.dev>
References: <504808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504808#issuecomment-4243742936
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `buildFeatures = [ "ssl" ];` can probably be removed, see https://github.com/vi/websocat/issues/272. It should already be set by default according to the [1.9.0 changelog](https://github.com/vi/websocat/releases/tag/v1.9.0) or [Cargo.toml](https://github.com/vi/websocat/blob/29c8c54d6f275519abc28f4cb90e1fa69e2fbcae/Cargo.toml#L84) so adding this line is no longer necessary.
