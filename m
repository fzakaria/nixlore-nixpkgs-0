From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_p11: 0.3.1 -> 0.6.1
Date: Mon, 02 Feb 2026 09:21:58 +0000
Message-ID: <486187.rc2753356679@nixpkgs.nixlore.dev>
In-Reply-To: <486187.patch.0d608ae588eb@nixpkgs.nixlore.dev>
References: <486187@nixpkgs.nixlore.dev> <486187.patch.0d608ae588eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486187#discussion_r2753356679
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pam_p11/package.nix b/pkgs/by-name/pa/pam_p11/package.nix
> @@ -12,26 +12,15 @@
> [...]
> +  version = "0.6.1";
>  
>    src = fetchFromGitHub {
>      owner = "OpenSC";
>      repo = "pam_p11";
>      rev = "pam_p11-${finalAttrs.version}";
> -    sha256 = "1caidy18rq5zk82d51x8vwidmkhwmanf3qm25x1yrdlbhxv6m7lk";
> +    sha256 = "sha256-BYpZM+j0F5qtbkNdAk2qAczGTBlXe87FLBzKwp7fw7U=";

```suggestion
    hash = "sha256-BYpZM+j0F5qtbkNdAk2qAczGTBlXe87FLBzKwp7fw7U=";
```
