From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cubeb: 0-unstable-2026-03-25 -> 0-unstable-2026-04-06
Date: Mon, 13 Apr 2026 15:02:40 +0000
Message-ID: <509075.r4099678215@nixpkgs.nixlore.dev>
In-Reply-To: <509075@nixpkgs.nixlore.dev>
References: <509075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509075#pullrequestreview-4099678215
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The new commit just removes VLA usage from jack backend, this shouldn't break anything. qcm is a preexisting failure.

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: marcin-serwin <marcin-serwin@users.noreply.github.com>
