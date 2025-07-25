From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eduvpn-daemon: init at 3.3.1
Date: Fri, 25 Jul 2025 00:48:16 +0000
Message-ID: <428103.rc2229863269@nixpkgs.nixlore.dev>
In-Reply-To: <428103.patch.55edeef84715@nixpkgs.nixlore.dev>
References: <428103@nixpkgs.nixlore.dev> <428103.patch.55edeef84715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428103#discussion_r2229863269
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/eduvpn-daemon/package.nix b/pkgs/by-name/ed/eduvpn-daemon/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pname = "eduvpn-daemon";
> +  version = "3.3.1";
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "eduVPN";
> +    repo = "vpn-daemon";
> +    rev = version;

```suggestion
    tag = version;
```
