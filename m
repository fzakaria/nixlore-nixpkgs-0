From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnugrep, diffutils: fix cross on Darwin
Date: Sat, 27 Dec 2025 15:23:07 +0000
Message-ID: <462729.c3694040969@nixpkgs.nixlore.dev>
In-Reply-To: <462729@nixpkgs.nixlore.dev>
References: <462729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462729#issuecomment-3694040969
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to backport this pair to `staging-25.11` to fix aarch64-darwin stdenv build on Hydra.
https://hydra.nixos.org/jobset/nixpkgs/staging-25.11
