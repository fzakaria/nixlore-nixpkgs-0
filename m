From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: migrate python 3 packages to by-name
Date: Sun, 11 Jan 2026 15:08:41 +0000
Message-ID: <478818.rc2679692300@nixpkgs.nixlore.dev>
In-Reply-To: <478818.patch.5ced646b4799@nixpkgs.nixlore.dev>
References: <478818@nixpkgs.nixlore.dev> <478818.patch.5ced646b4799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478818#discussion_r2679692300
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/namespaced-openvpn/package.nix b/pkgs/by-name/na/namespaced-openvpn/package.nix
> @@ -1,23 +1,24 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "slingamn";
> -    repo = pname;
> +    repo = "namespaced-openvpn";
>      rev = "a3fa42b2d8645272cbeb6856e26a7ea9547cb7d1";
> -    sha256 = "+Fdaw9EGyFGH9/DSeVJczS8gPzAOv+qn+1U20zQBBqQ=";
> +    hash = "sha256-+Fdaw9EGyFGH9/DSeVJczS8gPzAOv+qn+1U20zQBBqQ=

Make this one line again.
