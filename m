From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages: Migrate to rocm-systems/rocm-libraries monorepos
Date: Mon, 16 Mar 2026 16:13:24 +0000
Message-ID: <500021.c4068872350@nixpkgs.nixlore.dev>
In-Reply-To: <500021@nixpkgs.nixlore.dev>
References: <500021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500021#issuecomment-4068872350
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm answering partially from my phone. "fetch each monorepo fully once" I didn't do that because one of the packages required the custom postfetch logic to compress 5gb yaml files so I wanted to leave individual package logic flexible. While the approach is less optimal, it's more flexible and the updates are rare. And imo the small derivation wrapper was justified because it cuts on common repeated logic that is the same for each monorepo package. But I don't have strong feelings towards it, it just made sense to me.
