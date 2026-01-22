From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel: allow S.M.A.R.T monitoring
Date: Thu, 22 Jan 2026 12:40:36 +0000
Message-ID: <460730.rc2716749216@nixpkgs.nixlore.dev>
In-Reply-To: <460730.patch.a11465f820a3@nixpkgs.nixlore.dev>
References: <460730@nixpkgs.nixlore.dev> <460730.patch.a11465f820a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460730#discussion_r2716749216
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
> @@ -19,6 +19,29 @@ in
>      openFirewall = (lib.mkEnableOption "") // {
>        description = "Whether to open the firewall port (default 45876).";
>      };
> +    smartmon = {
> +      enable = lib.mkOption {
> +        default = true;
> +        example = false;

```suggestion
        default = false;
        example = true;
```
If I remember correctly, we said that the feature should be opt in, so hard drives are not kept on the whole time?
