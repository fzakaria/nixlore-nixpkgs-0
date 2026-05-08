From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nirimod: init at 0-unstable-2026-07-27
Date: Fri, 08 May 2026 11:46:56 +0000
Message-ID: <511328.c4406158334@nixpkgs.nixlore.dev>
In-Reply-To: <511328@nixpkgs.nixlore.dev>
References: <511328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511328#issuecomment-4406158334
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coolGi69 thanks - both done:

- added `passthru.updateScript = unstableGitUpdater { };` so r-ryantm can pick it up
- squashed the two commits into a single `nirimod: init at 0-unstable-2026-04-30` (force-pushed)
