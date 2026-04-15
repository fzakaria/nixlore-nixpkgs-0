From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Nixos test driver: Use ty and ruff instead of mypy and pyflakes on test scripts
Date: Wed, 15 Apr 2026 13:46:33 +0000
Message-ID: <509615.c4252594619@nixpkgs.nixlore.dev>
In-Reply-To: <509615@nixpkgs.nixlore.dev>
References: <509615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509615#issuecomment-4252594619
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ma27 this has huge potential to fail on some tests where it's difficult to fix that beforehand as it's unclear what those tests would be and it's also not easy to find out.

How shall we proceed? just try and say "ok we're at the sprint now anyway and can quickly fix it" and tell the staging people that we're available?
