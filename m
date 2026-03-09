From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prefetch-npm-deps: support file: scheme for dependencies
Date: Mon, 09 Mar 2026 11:14:48 +0000
Message-ID: <484423.c4023008170@nixpkgs.nixlore.dev>
In-Reply-To: <484423@nixpkgs.nixlore.dev>
References: <484423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484423#issuecomment-4023008170
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar `makeCacheWritable` is only needed when running `npm install`, i.e., in the derivation for a given npm project; not when prefetching deps.

Asking review from @Mic92 since they've been making changes to this package recently.
