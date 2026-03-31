From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luarocks-packages.csv: fix unsupported comment + bumped luarocks-nix
Date: Tue, 31 Mar 2026 20:23:07 +0000
Message-ID: <505122.rc3018187037@nixpkgs.nixlore.dev>
In-Reply-To: <505122.rc3017662301@nixpkgs.nixlore.dev>
References: <505122@nixpkgs.nixlore.dev> <505122.rc3017662301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505122#discussion_r3018187037
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/.editorconfig b/pkgs/development/lua-modules/.editorconfig
> @@ -0,0 +1,4 @@
> +[generated-packages.nix]
> +charset = unset
> +indent_style = unset
> +trim_trailing_whitespace = unset

Explicitly unsetting everything with editorconfig
