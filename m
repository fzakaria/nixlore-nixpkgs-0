From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure zulip
Date: Sat, 30 May 2026 01:26:01 +0000
Message-ID: <525631.c4581126661@nixpkgs.nixlore.dev>
In-Reply-To: <525631@nixpkgs.nixlore.dev>
References: <525631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525631#issuecomment-4581126661
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not really a build failure. Electron is known hard to upgrade so our zulip package is pinned to electron 39 which reflects what upstream is using (https://github.com/zulip/zulip-desktop/blob/4571d11e7abd8f6faa6c9dc15351de32d31b7366/changelog.md#L5-L14) and electron package reflects the fact that it gets EOLed. But some work made in progress by upstream zulip/zulip-desktop#1495 until that (or any other PR that upgrades electron) gets landed, you can install zulip as instructed in the console log.
