From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaziPlugins.jjui: init at 0-unstable-2026-01-17
Date: Sat, 17 Jan 2026 13:27:08 +0000
Message-ID: <481008.rc2701103706@nixpkgs.nixlore.dev>
In-Reply-To: <481008.patch.f4aaf9b4e420@nixpkgs.nixlore.dev>
References: <481008@nixpkgs.nixlore.dev> <481008.patch.f4aaf9b4e420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481008#discussion_r2701103706
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/plugins/jjui/default.nix b/pkgs/by-name/ya/yazi/plugins/jjui/default.nix

Not sure if we want this. On the one hand, this makes the plugin self-contained, but on the other it could also lead to inconsistencies. For example, if users change the packages in their [jujutsu home-manager modules](https://home-manager-options.extranix.com/?query=jj&release=release-25.11), this won't be reflected in the plugin unless they also override it.
