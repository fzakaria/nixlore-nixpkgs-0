From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.markdown-preview-nvim: use yarnConfigHook
Date: Sun, 22 Feb 2026 15:47:30 +0000
Message-ID: <493064.rc2838152729@nixpkgs.nixlore.dev>
In-Reply-To: <493064.patch.4cd2fa40c461@nixpkgs.nixlore.dev>
References: <493064@nixpkgs.nixlore.dev> <493064.patch.4cd2fa40c461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493064#discussion_r2838152729
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1951,14 +1951,18 @@ assertNoAdditions {
>    markdown-preview-nvim =

We should probably just move this whole thing out into `non-generated` for how custom it feels.
