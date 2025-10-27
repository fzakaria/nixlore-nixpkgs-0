From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.tmux-session-manager: init at 1.1.1
Date: Mon, 27 Oct 2025 16:09:22 +0000
Message-ID: <456162.rc2466258205@nixpkgs.nixlore.dev>
In-Reply-To: <456162.patch.b1b9a18756d8@nixpkgs.nixlore.dev>
References: <456162@nixpkgs.nixlore.dev> <456162.patch.b1b9a18756d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456162#discussion_r2466258205
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -938,6 +938,24 @@ in
> [...]
> +  tmux-session-manager = mkTmuxPlugin rec {
> +    pluginName = "tmux-session-manager";
> +    version = "1.1.1";
> +    src = fetchFromGitHub {
> +      owner = "PhilVoel";
> +      repo = "tmux-session-manager";
> +      tag = "v${version}";
> +      sha256 = "sha256-WzzqfMRAF8vxrnYnudD6CZVn52bZyCSRaByQRRRK9X8=";

```suggestion
      hash = "sha256-WzzqfMRAF8vxrnYnudD6CZVn52bZyCSRaByQRRRK9X8=";
```
