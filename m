From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa: don't apply autoPatchelfHook on darwin
Date: Mon, 24 Nov 2025 13:21:18 +0000
Message-ID: <464391.rc2556274755@nixpkgs.nixlore.dev>
In-Reply-To: <464391.patch.30848378e38e@nixpkgs.nixlore.dev>
References: <464391@nixpkgs.nixlore.dev> <464391.patch.30848378e38e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464391#discussion_r2556274755
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sherpa/package.nix b/pkgs/by-name/sh/sherpa/package.nix

This is not possible on darwin too. I guess on darwin we need some `install_name_tool` or such commands
