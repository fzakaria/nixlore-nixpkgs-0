From: "zodman" <zodman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat-matrix-rs: init at 0-unstable-2025-10-09
Date: Fri, 27 Feb 2026 16:33:50 +0000
Message-ID: <491595.c3973890388@nixpkgs.nixlore.dev>
In-Reply-To: <491595@nixpkgs.nixlore.dev>
References: <491595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491595#issuecomment-3973890388
X-GitHub-Login: zodman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Weechat doesn't automatically see the plugin because it is looking for XXX-store1, not `nix-profile`.
> > Can I tell Nix, "install these so file in the Weechat store"?
> 
> Reading through the [reference manual section on WeeChat](https://nixos.org/manual/nixpkgs/unstable/#sec-weechat) and the [corresponding section in the WeeChat wrapper derivation](https://github.com/NixOS/nixpkgs/blob/dfaba862818c9c870bd15c45e1baa04be6f20699/pkgs/applications/networking/irc/weechat/wrapper.nix#L28), you can apparently override `weechat` with your choice of plugins.
> 
> Maybe we should add an entry for `weechat-matrix-rs` to `availablePlugins` so that it's easier for users to add it?

Im gonna try  thank you await the PR request review :)
