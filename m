From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Detect ELF ABI version for bpf build on powerpc64
Date: Wed, 23 Jul 2025 10:19:59 +0000
Message-ID: <426919.c3106874318@nixpkgs.nixlore.dev>
In-Reply-To: <426919@nixpkgs.nixlore.dev>
References: <426919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426919#issuecomment-3106874318
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense!

Will convert this to a draft for now, just so I don't forget about this matter.

> Why don't we send them a PR with these changes?

Moved the decision of what ABI version to use into the Meson code, and submitted it upstream: https://github.com/systemd/systemd/pull/38307
