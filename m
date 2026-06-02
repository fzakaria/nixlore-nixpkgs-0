From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.goodwe: init at 0.9.9.30
Date: Tue, 02 Jun 2026 05:15:12 +0000
Message-ID: <526973.rc3338833383@nixpkgs.nixlore.dev>
In-Reply-To: <526973.r4406720850@nixpkgs.nixlore.dev>
References: <526973@nixpkgs.nixlore.dev> <526973.r4406720850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526973#discussion_r3338833383
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/goodwe-inverter/package.nix b/pkgs/servers/home-assistant/custom-components/goodwe-inverter/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  dependencies = [
> +    goodwe
> +  ];
> +
> +  ignoreVersionRequirement = [ "goodwe" ];
> +
> +  meta = {
> +    changelog = "https://github.com/mletenay/home-assistant-goodwe-inverter/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/mletenay/home-assistant-goodwe-inverter/releases/tag/${src.tag}";
```
