From: "Noi0103" <Noi0103@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] python3Packages.mako: 1.3.10 -> 1.3.12
Date: Wed, 02 Dec 2026 11:38:34 +0000
Message-ID: <596558.c7344203923@nixpkgs.nixlore.dev>
In-Reply-To: <596558@nixpkgs.nixlore.dev>
References: <596558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596558#issuecomment-7344203923
X-GitHub-Login: Noi0103
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff from the nixpkgs-commit-check bot looks a bit hard to understand imo. I only avoided using `setuptools_80` and remained with `setuptools`.

Cherry-picking commit 18595c6f5685c27fc291ae76204d139d81d97c9e and then remaining with `distutils` instead of `distutils_80` on that should also work but increases the diff. I have not gone further down this path to test this.
