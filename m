From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simulide: migrate versions to wrappers
Date: Tue, 24 Mar 2026 20:54:46 +0000
Message-ID: <503087.c4121299385@nixpkgs.nixlore.dev>
In-Reply-To: <503087@nixpkgs.nixlore.dev>
References: <503087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503087#issuecomment-4121299385
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, it works, but it breaks the override interface. `simulide_1_2_0.override { ... }` would not really work anymore.
This is mainly what I dislike about forcing everything into `pkgs/by-name`.

I don't know of a better multi-versioning scheme other than what I've been doing that also works with `pkgs/by-name`.
(I'm also doing something like this in the `uiua` package)
