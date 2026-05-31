From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: add option to load yaml configurations for automations, scripts, and scenes generated from the UI
Date: Sun, 31 May 2026 16:50:48 +0000
Message-ID: <446543.rc3330589925@nixpkgs.nixlore.dev>
In-Reply-To: <446543.patch.903dfdfad898@nixpkgs.nixlore.dev>
References: <446543@nixpkgs.nixlore.dev> <446543.patch.903dfdfad898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446543#discussion_r3330589925
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -478,6 +516,14 @@ in
>        '';
>      };
>  
> +    includeUIYaml = mkOption {

```suggestion
    includeUIgeneratedYamlFiles = mkOption {
```
Maybe to long? But I think we should expand the option slightly.
