From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve `security.audit{,d}`
Date: Wed, 30 Jul 2025 09:26:45 +0000
Message-ID: <429553.c3135511836@nixpkgs.nixlore.dev>
In-Reply-To: <429553@nixpkgs.nixlore.dev>
References: <429553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429553#issuecomment-3135511836
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also: Audit is already part of every nixos closure, simply from being a dependency of systemd. These module changes don't actually change that fact. Its good to try and do some cleanup, but some of the motivation seems invalid to me.

The `lib` output is but not the `bin` output. These modules pull in the `bin` output.
