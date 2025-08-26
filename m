From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] phosh: 0.44.1 -> 0.48.0
Date: Tue, 26 Aug 2025 15:14:05 +0000
Message-ID: <433732.rc2301329783@nixpkgs.nixlore.dev>
In-Reply-To: <433732.patch.97c7fb1c7f16@nixpkgs.nixlore.dev>
References: <433732@nixpkgs.nixlore.dev> <433732.patch.97c7fb1c7f16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433732#discussion_r2301329783
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
> @@ -39,16 +39,40 @@
> [...]
> +  };
> +
> +  # Derived from subprojects/gvc.wrap
> +  gvc = fetchFromGitLab {
> +    domain = "gitlab.gnome.org";
> +    owner = "GNOME";
> +    repo = "libgnome-volume-control";
> +    rev = "5f9768a2eac29c1ed56f1fbb449a77a3523683b6";

No tags in the repo 😭
