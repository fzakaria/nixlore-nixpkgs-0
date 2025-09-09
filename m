From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/sshwifty: init module and test
Date: Tue, 09 Sep 2025 15:58:56 +0000
Message-ID: <437851.rc2334104750@nixpkgs.nixlore.dev>
In-Reply-To: <437851.patch.695b0bfbe309@nixpkgs.nixlore.dev>
References: <437851@nixpkgs.nixlore.dev> <437851.patch.695b0bfbe309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437851#discussion_r2334104750
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sshwifty.nix b/nixos/modules/services/web-apps/sshwifty.nix
> @@ -0,0 +1,144 @@
> [...]
> +  options.services.sshwifty = {
> +    enable = lib.mkEnableOption "Sshwifty";
> +    package = lib.mkPackageOption pkgs "sshwifty" { };
> +    settings = lib.mkOption {
> +      type = format.type;
> +      description = ''
> +        Configuration for Sshwifty. See
> +        <https://github.com/nirui/sshwifty/tree/master?tab=readme-ov-file#configuration>

```suggestion
        [the Sshwifty documentation](https://github.com/nirui/sshwifty/tree/master?tab=readme-ov-file#configuration)
```
This will probably look better in the manual as a markdown hyperlink.
