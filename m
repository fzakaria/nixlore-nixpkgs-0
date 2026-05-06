From: "coolGi69" <coolGi69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nirimod: init at 0-unstable-2026-07-27
Date: Wed, 06 May 2026 08:31:14 +0000
Message-ID: <511328.c4386313642@nixpkgs.nixlore.dev>
In-Reply-To: <511328@nixpkgs.nixlore.dev>
References: <511328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511328#issuecomment-4386313642
X-GitHub-Login: coolGi69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Potentially add `passthru.updateScript = unstableGitUpdater { };` so that the package can be auto-updated by @r-ryantm.

Also, please squish the commits rather than updating in the same PR.
