From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: patch out Werror
Date: Mon, 13 Oct 2025 11:58:21 +0000
Message-ID: <451301.c3397222270@nixpkgs.nixlore.dev>
In-Reply-To: <451301@nixpkgs.nixlore.dev>
References: <451301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451301#issuecomment-3397222270
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is disabling Werror for ente-auth itself, not just the dependency.

Less Werror in projects means less churn on updates and staging runs. 👍🏼 

> You should fix the code instead of disabling Werror.

Upstream should fix their code but having Werror in nixpkgs just breaks projects on gcc updates and creates useless churn. Werror is a development flag and most warnings related around type annotations and other subtle c/c++ things which a none c/c++ developer cannot fix realistically. 

I mean in the merged patch the warning was also just disabled which is equal to just turning off Werror.
