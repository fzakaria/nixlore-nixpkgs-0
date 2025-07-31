From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: fix static build
Date: Thu, 31 Jul 2025 09:18:06 +0000
Message-ID: <425678.c3139175218@nixpkgs.nixlore.dev>
In-Reply-To: <425678@nixpkgs.nixlore.dev>
References: <425678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425678#issuecomment-3139175218
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @XYenon, does https://github.com/NixOS/nixpkgs/pull/429585 work for you on fixing the static build? Or you are looking to fix something else entirely?

I tested `legacyPackages.aarch64-linux.pkgsStatic.e2fsprogs` to building with https://github.com/NixOS/nixpkgs/pull/429585 whereas it previously didn't.
