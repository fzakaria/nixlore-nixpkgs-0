From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.battery_notes: init at 3.3.0
Date: Sun, 08 Feb 2026 19:59:07 +0000
Message-ID: <488436.rc2779765508@nixpkgs.nixlore.dev>
In-Reply-To: <488436.patch.707b63d8513e@nixpkgs.nixlore.dev>
References: <488436@nixpkgs.nixlore.dev> <488436.patch.707b63d8513e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488436#discussion_r2779765508
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/battery_notes/package.nix b/pkgs/servers/home-assistant/custom-components/battery_notes/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +buildHomeAssistantComponent rec {
> +  owner = "andrew-codechimp";
> +  domain = "battery_notes";
> +  version = "3.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "andrew-codechimp";

```suggestion
    inherit owner;
