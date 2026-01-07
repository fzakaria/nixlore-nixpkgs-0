From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Revert "python3Packages.dataset: use sqlalchemy_1_4"
Date: Wed, 07 Jan 2026 10:11:18 +0000
Message-ID: <477562.c3718173603@nixpkgs.nixlore.dev>
In-Reply-To: <477562@nixpkgs.nixlore.dev>
References: <477562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477562#issuecomment-3718173603
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The above was written purely from the by-name perspective.

Even in `pkgs/by-name`, `overrideScope` should be used instead of versioned Python packages.
