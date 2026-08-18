From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazy-tmux: init at 0.2.1
Date: Tue, 18 Aug 2026 00:36:01 +0000
Message-ID: <553343.rc3799968621@nixpkgs.nixlore.dev>
In-Reply-To: <553343.patch.fc1a4abad30f@nixpkgs.nixlore.dev>
References: <553343@nixpkgs.nixlore.dev> <553343.patch.fc1a4abad30f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553343#discussion_r3799968621
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazy-tmux/package.nix b/pkgs/by-name/la/lazy-tmux/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  vendorHash = "sha256-wOEt++ZPUJ4fER7o/UiX9kzHaA0iTM3smgqJQdu9aSk=";
> +
> +  subPackages = [ "cmd/lazy-tmux" ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

```suggestion
```
`-s` implies `-w` fun fact
