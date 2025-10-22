From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch-scatter: init at 2.1.2
Date: Wed, 22 Oct 2025 12:34:36 +0000
Message-ID: <426378.c3432141674@nixpkgs.nixlore.dev>
In-Reply-To: <426378@nixpkgs.nixlore.dev>
References: <426378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426378#issuecomment-3432141674
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How have you been testing this? It doesn't eval currently because cudaVersion isn't present in cudaPackages.

It is present for me, although it does throw a deprecation warning. I will rework the package a bit.
