From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_cosh:_0.4.0_=E2=86=92_0.4.1;_vimPlugins.cosh:_i?= =?utf-8?q?nit_at_0.4.1?=
Date: Fri, 16 Oct 2026 16:02:34 +0000
Message-ID: <574272.rc4296650683@nixpkgs.nixlore.dev>
In-Reply-To: <574272.rc4294527318@nixpkgs.nixlore.dev>
References: <574272@nixpkgs.nixlore.dev> <574272.rc4294527318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574272#discussion_r4296650683
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/cosh/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/cosh/default.nix

I can’t reproduce this after a `touch x.cosh && nvim x.cosh`. The plugin is brand new & might be a minimum request (my feature request) so likely not heavily tested. I would say we _could_ just ship the `syntax/cosh.vim` file & let the user downstream enable it, but I think that might be an unexpected behavior to not get highlighting for the language you just enabled. All this should be doing `set filetype=cosh`.

We could also kick the can to a later version if required?
