From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.denote-nvim: init at 0.2-unstable-2026-10-07
Date: Fri, 09 Oct 2026 22:38:38 +0000
Message-ID: <572242.rc4235121663@nixpkgs.nixlore.dev>
In-Reply-To: <572242.patch.2dcc500eb431@nixpkgs.nixlore.dev>
References: <572242@nixpkgs.nixlore.dev> <572242.patch.2dcc500eb431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572242#discussion_r4235121663
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
> @@ -6,6 +6,7 @@ https://github.com/chrisbra/CheckAttach/,,
>  https://github.com/vim-scripts/Colour-Sampler-Pack/,,
>  https://github.com/CopilotC-Nvim/CopilotChat.nvim/,,
>  https://github.com/whonore/Coqtail/,,
> +https://github.com/cvigilv/denote.nvim/,main,

```suggestion
https://github.com/cvigilv/denote.nvim/,,
```

But keep generated.nix the same as it is now, the updater script will bump the version only when the latest tag will be newer than the pinned commit
