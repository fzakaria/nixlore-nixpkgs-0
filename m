From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intellij-idea: add jadewilk maintainer
Date: Wed, 25 Nov 2026 12:56:09 +0000
Message-ID: <592989.r6058005526@nixpkgs.nixlore.dev>
In-Reply-To: <592989@nixpkgs.nixlore.dev>
References: <592989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592989#pullrequestreview-6058005526
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for doing the update and for joining as a maintainer.

Please update the PR title to follow the title conventions.

Also note that any manually opened update PR might take a while to get merged, as no maintainers are on the team anymore. You should consider just adding yourself as a maintainer and waiting for the update bot to open a PR (which we as maintainers can merge).

The newly released update _should_ not be security critical for nixpkgs, as the JDK update was handled in #574181. As I understand the change should not actually contain anything else, and is likely just repacking the bundled JDK, which we don't use, but I have not confirmed this. If this is not the case, please let me know, then we should escalate this update for all IDEs ASAP.

Reviewed-by: theCapypara <theCapypara@users.noreply.github.com>
