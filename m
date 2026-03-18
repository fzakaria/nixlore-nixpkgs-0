From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kara: 0.8.0 -> 1.0.0
Date: Wed, 18 Mar 2026 00:11:22 +0000
Message-ID: <500751.rc2950168465@nixpkgs.nixlore.dev>
In-Reply-To: <500751@nixpkgs.nixlore.dev>
References: <500751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500751#discussion_r2950168465
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -114,6 +114,8 @@
>  
>  - Reloading or restarting systemd units from the NixOS activation script is deprecated, and will be removed in NixOS 26.11. This deprecation is part of a bigger effort to deprecate activation scripts altogether, which will take place over several releases. There are no in-tree usages of the now-deprecated reload/restart functionality.
>  
> +- `kara` has been updated to version 1.0.0, which migrates the KDE Plasma applet from a pure QML plasmoid to a compiled C++ plugin-based architecture. The package now requires CMake and KDE development dependencies to build. It can no longer be installed directly from the KDE Store.
> +

I am not sure we need this in the release notes unless it has breaking changes for users
