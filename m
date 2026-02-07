From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lichess-external-engine: init at a6ef15a
Date: Sat, 07 Feb 2026 12:11:29 +0000
Message-ID: <487931.rc2777473660@nixpkgs.nixlore.dev>
In-Reply-To: <487931.rc2777453669@nixpkgs.nixlore.dev>
References: <487931@nixpkgs.nixlore.dev> <487931.rc2777453669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487931#discussion_r2777473660
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lichess-external-engine/package.nix b/pkgs/by-name/li/lichess-external-engine/package.nix

> When you use a revision, the format should be [version]-unstable-[year]-[month]-[day]

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning

Ah, indeed!

Then yes, will correct

> Current tag is `1.0.0-alpha3`

Indeed, but it is [completely outdated](https://github.com/lichess-org/external-engine/compare/v1.0.0-alpha.3...main)

should we do `1.0.0-unstable-2024-05-10` or something like `1-unstable-2024-05-10` / `1.0-unstable-2024-05-10` or even `2-unstable-2024-05-10` (what it technically is) then?
