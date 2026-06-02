From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Tue, 02 Jun 2026 21:42:33 +0000
Message-ID: <446307.c4607245178@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4607245178
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What are the breaking changes? Normally a backport is also possible for new and updated modules.

@liamthexpl0rer there's no `localConfig` anymore. Some option moved from `localConfig` to `settings` while some other options within `settings` have been moved to `settings.config`, some have been removed.
