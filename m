From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.tmux-toggle-popup: init at 0.4.2
Date: Fri, 25 Jul 2025 12:30:54 +0000
Message-ID: <428294.rc2230966745@nixpkgs.nixlore.dev>
In-Reply-To: <428294.patch.55c52f46441f@nixpkgs.nixlore.dev>
References: <428294@nixpkgs.nixlore.dev> <428294.patch.55c52f46441f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428294#discussion_r2230966745
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -1057,6 +1057,25 @@ in
> [...]
> +  tmux-toggle-popup = mkTmuxPlugin rec {
> +    pluginName = "tmux-toggle-popup";
> +    rtpFilePath = "toggle-popup.tmux";
> +    version = "0.4.1";
> +    src = fetchFromGitHub {
> +      owner = "loichyan";
> +      repo = "tmux-toggle-popup";
> +      rev = "v${version}";

```suggestion
      tag = "v${version}";
```
