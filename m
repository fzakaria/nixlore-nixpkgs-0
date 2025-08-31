From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] vimPlugins: strictly enforce only overrides in `overrides.nix`
Date: Sun, 31 Aug 2025 15:25:24 +0000
Message-ID: <438906.rc2312513304@nixpkgs.nixlore.dev>
In-Reply-To: <438906.rc2312495610@nixpkgs.nixlore.dev>
References: <438906@nixpkgs.nixlore.dev> <438906.rc2312495610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438906#discussion_r2312513304
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -3252,10 +3213,6 @@ in
>      }
>    );
>  
> -  ssr = super.ssr-nvim.overrideAttrs {

yeah, nixpkgs will just convert `.` to `-`
