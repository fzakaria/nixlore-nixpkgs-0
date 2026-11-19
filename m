From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_cosh:_0.4.1_=E2=86=92_0.4.2;_vimPlugins.cosh:_r?= =?utf-8?q?emove_pipe_bug_patch?=
Date: Thu, 19 Nov 2026 08:46:36 +0000
Message-ID: <589605.rc4626303212@nixpkgs.nixlore.dev>
In-Reply-To: <589605.patch.bfd0031d5097@nixpkgs.nixlore.dev>
References: <589605@nixpkgs.nixlore.dev> <589605.patch.bfd0031d5097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589605#discussion_r4626303212
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/cosh/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/cosh/default.nix
> @@ -9,10 +9,6 @@ vimUtils.buildVimPlugin {
>    pname = "cosh";
>    inherit (cosh) version;
>    src = "${cosh.src}/vim";
> -  patches = [
> -    # Unescaped pipes, `|`, crashes. Patch emailed.
> -    ./vim-escape-pipes.diff

Did you delete the file?
