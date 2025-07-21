From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lib/testing: add separate configuration option for composability
Date: Mon, 21 Jul 2025 20:25:57 +0000
Message-ID: <427207.rc2220238538@nixpkgs.nixlore.dev>
In-Reply-To: <427207.patch.3b40a278d132@nixpkgs.nixlore.dev>
References: <427207@nixpkgs.nixlore.dev> <427207.patch.3b40a278d132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427207#discussion_r2220238538
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/stalwart/stalwart-mail.nix b/nixos/tests/stalwart/stalwart-mail.nix
> @@ -10,13 +10,10 @@ in
>  {
>    name = "stalwart-mail";
>  
> +  nodes.main.configuration = import ./stalwart-mail-config.nix;

```suggestion
  nodes.main.configuration = ./stalwart-mail-config.nix;
```
