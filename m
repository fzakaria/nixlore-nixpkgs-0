From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant.custom-components.rako: init at 0.0.6
Date: Thu, 02 Oct 2025 11:10:53 +0000
Message-ID: <447283.rc2398364757@nixpkgs.nixlore.dev>
In-Reply-To: <447283.patch.5264372851a0@nixpkgs.nixlore.dev>
References: <447283@nixpkgs.nixlore.dev> <447283.patch.5264372851a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447283#discussion_r2398364757
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/rako/package.nix b/pkgs/servers/home-assistant/custom-components/rako/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  owner = "princekama";
> +  domain = "rako";
> +  version = "0.0.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "princekama";
> +    repo = "home-assistant-rako";
> +    rev = "v${version}";

```suggestion
tag = "v${version}";
```
