From: "rebmit" <rebmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny{-unwrapped,-desktop}: 4.12.2 -> 4.12.3
Date: Tue, 23 Jun 2026 15:53:44 +0000
Message-ID: <534269.rc3461087835@nixpkgs.nixlore.dev>
In-Reply-To: <534269.rc3460997870@nixpkgs.nixlore.dev>
References: <534269@nixpkgs.nixlore.dev> <534269.rc3460997870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534269#discussion_r3461087835
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/cinny-desktop/package.nix b/pkgs/by-name/ci/cinny-desktop/package.nix

For the upcoming v4.12.5 (which includes https://github.com/cinnyapp/cinny-desktop/commit/3236388aad80e899f5b8e8f3f65747676b532885), I guess simply applying `del(.plugins.updater)` will be sufficient to properly disable the auto updater dialog.
