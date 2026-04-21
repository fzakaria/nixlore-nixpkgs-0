From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zellijPlugins: init
Date: Tue, 21 Apr 2026 08:37:54 +0000
Message-ID: <511825.rc3116126404@nixpkgs.nixlore.dev>
In-Reply-To: <511825.rc3115497439@nixpkgs.nixlore.dev>
References: <511825@nixpkgs.nixlore.dev> <511825.rc3115497439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511825#discussion_r3116126404
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-multiplexers/tmux-plugins/tmux-fingers/default.nix b/pkgs/applications/terminal-multiplexers/tmux-plugins/tmux-fingers/default.nix

I moved tmux plugins, because I thought tmux and zellij should be in one category (terminal multiplexers)

I can revert this and move zellij plugins to `pkgs/applications/misc` or separate moving tmux stuff into a different commit
