From: "dimbtp" <dimbtp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim: wrapper.nix doesn't check `share/applications` folder before handling
Date: Tue, 21 Apr 2026 11:34:46 +0000
Message-ID: <512052.c4288198962@nixpkgs.nixlore.dev>
In-Reply-To: <512052@nixpkgs.nixlore.dev>
References: <512052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512052#issuecomment-4288198962
X-GitHub-Login: dimbtp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PerchunPak NixVim doesn't provide options for addtional works in phases. My simple workaround is adding overlay on `nixpkgs`'s `wrapNeovimUnstable` that removes `share/applications` related lines in `postBuild` option.

@ShadowRZ No, I use neovim from nixpkgs.
