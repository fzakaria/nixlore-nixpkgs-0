From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jackett: option for ServerConfig.json
Date: Fri, 03 Oct 2025 20:41:42 +0000
Message-ID: <429104.rc2403299482@nixpkgs.nixlore.dev>
In-Reply-To: <429104.patch.a002cc71f181@nixpkgs.nixlore.dev>
References: <429104@nixpkgs.nixlore.dev> <429104.patch.a002cc71f181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429104#discussion_r2403299482
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jackett.nix b/nixos/modules/services/misc/jackett.nix
> @@ -58,6 +64,18 @@ in
>        description = "Jackett";
>        after = [ "network.target" ];
>        wantedBy = [ "multi-user.target" ];
> +      preStart = # bash
> +        ''

```suggestion
      preStart = /* bash */ ''
```
I believe this is the more common format? Or are my habits out of date? At least on my editor this triggers proper nested syntax highlighting.
