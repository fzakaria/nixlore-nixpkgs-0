From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Sat, 02 Aug 2025 14:45:23 +0000
Message-ID: <430180.rc2249269845@nixpkgs.nixlore.dev>
In-Reply-To: <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev> <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2249269845
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubemqctl/package.nix b/pkgs/by-name/ku/kubemqctl/package.nix
> @@ -32,7 +32,7 @@ buildGoModule rec {
>  
>    meta = {
>      homepage = "https://github.com/kubemq-io/kubemqctl";
> -    description = "Kubemqctl is a command line interface (CLI) for Kubemq Kubernetes Message Broker";
> +    description = "A command line interface (CLI) for Kubemq Kubernetes Message Broker";

```suggestion
    description = "Command line interface (CLI) for Kubemq Kubernetes Message Broker";
```
