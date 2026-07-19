From: "gquetel" <gquetel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlflow: allow pandas 3
Date: Sun, 19 Jul 2026 11:40:11 +0000
Message-ID: <542004.c5015569368@nixpkgs.nixlore.dev>
In-Reply-To: <542004@nixpkgs.nixlore.dev>
References: <542004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542004#issuecomment-5015569368
X-GitHub-Login: gquetel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still a draft @sarahec, do you intend to make further changes ? the failing builds appear as unrelated but likely due to packages relying on `pkg_resources` deprecated in the latest version of setuptools (should I open an issue for that?).
