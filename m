From: "bornav" <bornav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Openshell update and rework
Date: Wed, 08 Jul 2026 05:53:37 +0000
Message-ID: <538424.c4911789037@nixpkgs.nixlore.dev>
In-Reply-To: <538424@nixpkgs.nixlore.dev>
References: <538424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538424#issuecomment-4911789037
X-GitHub-Login: bornav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> . I'm not really familiar with either rust or mise but a glimpse at the mise.toml and related files in the repo

yeah running build with mise is a one liner, issue is mise is magaging dependencies by itself so it needs network access, we would need multi step sandboxes, if there is a nice "nix" way of handling this, compiling from source is easy, i just dont know how to that would be done except manualy declaring each package, and making sure they are following what upstream uses
