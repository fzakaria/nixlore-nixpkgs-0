From: "utopiatopia" <utopiatopia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-editor: 31.0.0 -> 31.6.0
Date: Tue, 25 Aug 2026 11:15:43 +0000
Message-ID: <553500.rc3852398603@nixpkgs.nixlore.dev>
In-Reply-To: <553500.rc3851663661@nixpkgs.nixlore.dev>
References: <553500@nixpkgs.nixlore.dev> <553500.rc3851663661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553500#discussion_r3852398603
X-GitHub-Login: utopiatopia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-editor/package.nix b/pkgs/by-name/au/auto-editor/package.nix

It seems like a minimal fork of `lame`. Doesn’t seem worth it have it to do the exact same thing. The [AUR](https://aur.archlinux.org/packages/auto-editor) and [Homebrew](https://github.com/Homebrew/homebrew-core/blob/c48bea52f17a2e50abdaf1f7378135964127e11b/Formula/a/auto-editor.rb) (upstream maintainer manages the latter mostly) don’t bother to use the fork. I presume upstream uses it for their own binary releases.
