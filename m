From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: migrate lovelace config to dashboards format
Date: Sun, 03 May 2026 19:44:50 +0000
Message-ID: <490587.rc3178662340@nixpkgs.nixlore.dev>
In-Reply-To: <490587.patch.8bd5215cad55@nixpkgs.nixlore.dev>
References: <490587@nixpkgs.nixlore.dev> <490587.patch.8bd5215cad55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490587#discussion_r3178662340
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -428,21 +429,63 @@ in
> [...]
> +                      mode = "yaml";
> +                      filename = "ui-lovelace.yaml";
> +                      title = "Overview";
> +                      icon = "mdi:view-dashboard";
> +                      show_in_sidebar = true;
> +                    };
> +                  }
> +                '';

```suggestion
```
Let's not repeat the default as an example.
