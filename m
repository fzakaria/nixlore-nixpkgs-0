From: "YuanYuYuan" <YuanYuYuan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: remove the unexpected key bindings
Date: Tue, 02 Dec 2025 10:51:47 +0000
Message-ID: <467061.c3601413698@nixpkgs.nixlore.dev>
In-Reply-To: <467061@nixpkgs.nixlore.dev>
References: <467061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467061#issuecomment-3601413698
X-GitHub-Login: YuanYuYuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Checked that `tv init bash` also contains shell completion functions. Could you ask upstream to separate shell completion and shell integration though?

~~Hi @Aleksanaa! Yes, I checked this before. Unfortunately, the whole point of their init is generating the completion with keybindings. It might be opinionated, but hard to say incorrect. Therefore, I suggest that we don't enable this by default and the user still can configure them by manually running tv init or via home-manager, etc.~~

I just found that it does contain some command line arguments completion that can be separated for zsh/bash/etc, except for Nushell. I will submit a PR to the upstream for this.
