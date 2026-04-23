From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zellijPlugins: init
Date: Thu, 23 Apr 2026 18:19:29 +0000
Message-ID: <511825.rc3132894849@nixpkgs.nixlore.dev>
In-Reply-To: <511825.rc3115497439@nixpkgs.nixlore.dev>
References: <511825@nixpkgs.nixlore.dev> <511825.rc3115497439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511825#discussion_r3132894849
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-multiplexers/tmux-plugins/tmux-fingers/default.nix b/pkgs/applications/terminal-multiplexers/tmux-plugins/tmux-fingers/default.nix

Huh. If we'd want to replicate `ankiPlugins` we could even put it in passthru (i.e. so that we don't have to touch all-packages), so then you get `zellij.plugins.<name>`. But either way it doesn't matter to me that much since you don't get nixpkgs-merge-bot benefits... But yeah then indeed we don't have to get near tmux-plugins either...
