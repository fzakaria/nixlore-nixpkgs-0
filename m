From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Sun, 18 Jan 2026 01:12:27 +0000
Message-ID: <481112.c3764559377@nixpkgs.nixlore.dev>
In-Reply-To: <481112@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#issuecomment-3764559377
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For some reason efi-directory is looking for `/bin.mod`. This means we can't build iso images just yet.

I think we *want* working ISO images though. Should maybe be a PR until you've worked that out?

Also, please target `staging-nixos`.
https://github.com/NixOS/nixpkgs/blob/80f2dc3bafb68e8574f1adcbf982e328c43cfa33/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging
