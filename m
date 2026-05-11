From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-05-08
Date: Mon, 11 May 2026 12:03:41 +0000
Message-ID: <517946.c4420497575@nixpkgs.nixlore.dev>
In-Reply-To: <517946@nixpkgs.nixlore.dev>
References: <517946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517946#issuecomment-4420497575
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK, pulled for *-linux, as it sounds pretty annoying and the work lost won't be that large at this moment yet.

Makes sense, but just a heads-up that the issue also affects darwin (for example, `man 5 home-configuration.nix` is big enough to cause a similar issue for darwin users of Home-Manager).

But yes, the biggest issue is `man 5 configuration.nix` since this one is taking ~30s to render.
