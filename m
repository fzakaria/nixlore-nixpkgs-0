From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.icloud3: init at 3.7.7
Date: Wed, 04 Nov 2026 14:11:15 +0000
Message-ID: <582910.rc4468574658@nixpkgs.nixlore.dev>
In-Reply-To: <582910.patch.6ea1193febd1@nixpkgs.nixlore.dev>
References: <582910@nixpkgs.nixlore.dev> <582910.patch.6ea1193febd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582910#discussion_r4468574658
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/icloud3/package.nix b/pkgs/servers/home-assistant/custom-components/icloud3/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  src = fetchFromGitHub {
> +    inherit owner;
> +    repo = "icloud3";
> +    tag = "v${version}";
> +    hash = "sha256-b2QFG3lz/LsUFMJw3R5D6wPxCoY/ZowctB4IOzarb3c=";
> +  };
> +
> +  dependencies = with home-assistant.python3Packages; [

```suggestion
  dependencies = [
```
those are passed in as inputs
