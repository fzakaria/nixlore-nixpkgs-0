From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "cups: add `doc` output"
Date: Wed, 26 Aug 2026 06:00:35 +0000
Message-ID: <556624.c5421255329@nixpkgs.nixlore.dev>
In-Reply-To: <556624@nixpkgs.nixlore.dev>
References: <556624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556624#issuecomment-5421255329
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It **is** an annoyingly big rebuild.  Ideas are very welcome.  Just overriding the service's `cups = cfg.package;` didn't work for me either.
