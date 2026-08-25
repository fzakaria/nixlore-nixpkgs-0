From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/soju: Replace enableMessageLogging with messageStoreDriver
Date: Tue, 25 Aug 2026 23:14:58 +0000
Message-ID: <552962.rc3858290725@nixpkgs.nixlore.dev>
In-Reply-To: <552962.patch.37e9ec2cce21@nixpkgs.nixlore.dev>
References: <552962@nixpkgs.nixlore.dev> <552962.patch.37e9ec2cce21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552962#discussion_r3858290725
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/soju.nix b/nixos/modules/services/networking/soju.nix
> @@ -34,6 +36,12 @@ let
>    '';
>  in
>  {
> +  imports = [
> +    (lib.mkRemovedOptionModule [ "services" "soju" "enableMessageLogging" ] ''
> +      Set messageStoreDriver instead. A value of "fs" is equivalent to the previous default of

```suggestion
      Set the enum services.soju.messageStoreDriver instead. A value of "fs" is equivalent to the previous default of
```
