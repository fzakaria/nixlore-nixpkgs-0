From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zellijPlugins: init
Date: Tue, 21 Apr 2026 10:21:19 +0000
Message-ID: <511825.rc3116726772@nixpkgs.nixlore.dev>
In-Reply-To: <511825.rc3115497439@nixpkgs.nixlore.dev>
References: <511825@nixpkgs.nixlore.dev> <511825.rc3115497439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511825#discussion_r3116726772
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-multiplexers/tmux-plugins/tmux-fingers/default.nix b/pkgs/applications/terminal-multiplexers/tmux-plugins/tmux-fingers/default.nix

No, it would not, unfortunately. `pkgs/by-name` does not call [`lib.recurseIntoAttrs`](https://noogle.dev/f/lib/recurseIntoAttrs/), which means hydra won't look inside the attrset
