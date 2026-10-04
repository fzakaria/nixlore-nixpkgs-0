From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magma: 2.9.0 -> 2.10.0, unbreak cuda build
Date: Sun, 04 Oct 2026 04:50:48 +0000
Message-ID: <568229.c5976705707@nixpkgs.nixlore.dev>
In-Reply-To: <568229@nixpkgs.nixlore.dev>
References: <568229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568229#issuecomment-5976705707
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes https://github.com/NixOS/nixpkgs/pull/497675? Note that pr ran into issues with torch that [may](https://github.com/pytorch/pytorch/blob/v2.13.0/.ci/docker/common/install_magma.sh#L10) or [may not](https://github.com/pytorch/pytorch/issues/183741) still be an issue.
