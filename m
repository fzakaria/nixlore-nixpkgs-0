From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snowflake-cli: 3.11.0 -> 3.13.1
Date: Tue, 09 Dec 2025 22:14:58 +0000
Message-ID: <445841.c3634517953@nixpkgs.nixlore.dev>
In-Reply-To: <445841@nixpkgs.nixlore.dev>
References: <445841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445841#issuecomment-3634517953
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> --prefix PYTHONPATH

You should put it in PATH instead and replace `python -m pip` with `pip`.
