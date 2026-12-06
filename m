From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs.ssh: add enable option (default true)
Date: Sun, 06 Dec 2026 21:42:18 +0000
Message-ID: <534758.rc4819001084@nixpkgs.nixlore.dev>
In-Reply-To: <534758.patch.f209b0a024eb@nixpkgs.nixlore.dev>
References: <534758@nixpkgs.nixlore.dev> <534758.patch.f209b0a024eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534758#discussion_r4819001084
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -43,6 +43,10 @@ in
>  
>      programs.ssh = {
>  
> +      enable = lib.mkEnableOption "the system-wide OpenSSH client configuration, installing the `ssh` client and generating {file}`/etc/ssh/ssh_config`" // {

```suggestion
      enable = lib.mkEnableOption "the system-wide OpenSSH client configuration" // {
```
