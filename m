From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcache-tools: bcache enabled by default
Date: Sat, 04 Oct 2025 04:20:39 +0000
Message-ID: <448302.c3367878639@nixpkgs.nixlore.dev>
In-Reply-To: <448302@nixpkgs.nixlore.dev>
References: <448302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448302#issuecomment-3367878639
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bcache-tools has literally nothing to do with bcachefs. bcache is the block-level caching mechanism that *inspired* the file-system-level caching file system known as bcachefs. They're completely separate technologies that share inspiration and part of a name. The userspace tools for bcachefs are called bcachefs-tools, not bcache-tools.

Anyway, the reason bcache is enabled by default nowadays is because it has been for a very long time and disabling it is a breaking change.
