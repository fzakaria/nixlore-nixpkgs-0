From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkit: 126 -> 127
Date: Mon, 29 Dec 2025 16:51:46 +0000
Message-ID: <473068.r3616321079@nixpkgs.nixlore.dev>
In-Reply-To: <473068@nixpkgs.nixlore.dev>
References: <473068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473068#pullrequestreview-3616321079
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

https://git.grimmauld.de/Grimmauld/grimm-musl/commit/064dd8afcfc41c2083c0b8842b60e99bf6282fb5

https://github.com/user-attachments/assets/72a7454c-6d42-42fd-b08c-a13e2ca6eb52

#473403, #453557, #472008, #473068 on musl nixos and current staging, with a couple other fixes

Seems to work, polkit agent requests do work at least for run0. Socket is up, and it even works on musl.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
