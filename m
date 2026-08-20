From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] logseq_2: init at 2.0.2
Date: Thu, 20 Aug 2026 13:44:04 +0000
Message-ID: <516682.c5356732026@nixpkgs.nixlore.dev>
In-Reply-To: <516682@nixpkgs.nixlore.dev>
References: <516682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516682#issuecomment-5356732026
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To the people, who are subscribed to this PR, have you had any issues with the `logseq_2` package? Please also share if you have had no issues.

Also, if anyone's on `aarch64-darwin` could you try out whether semantic search is working for you? It's apparently a `aarch64-darwin`-only feature you can enable in the setting, but it tries to install some python packages via venv. I did not patch out this logic yet, as I have no way to test it currently, but I am interested if it works without any patches.
