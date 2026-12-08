From: "Noi0103" <Noi0103@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [26.05] python3Packages.wheel: 0.46.1 -> 0.47.0
Date: Tue, 08 Dec 2026 16:11:00 +0000
Message-ID: <596679.c7523010795@nixpkgs.nixlore.dev>
In-Reply-To: <596679@nixpkgs.nixlore.dev>
References: <596679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596679#issuecomment-7523010795
X-GitHub-Login: Noi0103
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been built against an internal package set (bundled with other security python Backports).
It only succeeded with the second cherry-pick "python3Packages.jupyter-packaging: disable FutureWarning ". There might be other packages that could break in the same way that I am not aware of.
