From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nano: refactor EDITOR out of nixos/environment
Date: Tue, 25 Nov 2025 01:50:36 +0000
Message-ID: <463568.c3573440646@nixpkgs.nixlore.dev>
In-Reply-To: <463568@nixpkgs.nixlore.dev>
References: <463568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463568#issuecomment-3573440646
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 25.11 branch-off is done, it should be okay to merge this.

Could you add a release note in "Backward Incompatibilities"?

For example:

> `programs.nano` now has a `defaultEditor` option enabled when nano itself is enabled, replacing the previous behavior where `EDITOR` was always set to `nano` unconditionally. For users who set a different editor as default, this will result in an evaluation error indicating a conflict with your chosen default editor. If you want to keep using Nano without making it the default editor, please set `programs.nano.defaultEditor` to `false`.

https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2605.section.md
