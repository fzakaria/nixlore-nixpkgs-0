From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-editor: fix cargo-about
Date: Sun, 07 Sep 2025 11:41:31 +0000
Message-ID: <440888.c3263713810@nixpkgs.nixlore.dev>
In-Reply-To: <440888@nixpkgs.nixlore.dev>
References: <440888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440888#issuecomment-3263713810
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wow, you were faster than me! #440898 However, I think that hardcoding the cargo-about version is better in this case, as it will fail to build on upstream Zed updates of cargo-about and force us to remove the patch from our package. (That's what I did in my PR ^^)

Historically there was no reason to have it hardcoded, it only ever broke because of the version check. Once it breaks for some other reason, we can address that reason, so I prefer to stick to the approach I chose in this PR.
