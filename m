From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] logseq_2: init at 2.0.2
Date: Wed, 21 Oct 2026 09:43:24 +0000
Message-ID: <516682.c6312927103@nixpkgs.nixlore.dev>
In-Reply-To: <516682@nixpkgs.nixlore.dev>
References: <516682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516682#issuecomment-6312927103
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, thanks for packaging the new version. By the way, 2.0.2 is out now. And it changed the package layout a bit, so it might be worth updating this PR (or separating them as suggested above). The UI package is now the workspace root. The CLI provides bundled skills that need some shuffling at build time to get e.g. `logseq skill show` to work.
