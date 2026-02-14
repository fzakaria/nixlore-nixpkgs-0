From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enola: init at 0.4.0
Date: Sat, 14 Feb 2026 11:50:32 +0000
Message-ID: <478750.rc2807404363@nixpkgs.nixlore.dev>
In-Reply-To: <478750.patch.9c1f373c8d66@nixpkgs.nixlore.dev>
References: <478750@nixpkgs.nixlore.dev> <478750.patch.9c1f373c8d66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478750#discussion_r2807404363
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/enola/package.nix b/pkgs/by-name/en/enola/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    hash = "sha256-vXc/Ak4IUIzZwH67jEZrsrWk9DPbJvGuXpqIdauIOZ0=";
> +  };
> +
> +  vendorHash = "sha256-8xwvnwpK/jExB3U7EA3Xa5kpUbqN27qvUrIwCAwWbE4=";
> +
> +  meta = {
> +    description = "CLI to find social media accounts by username, similar to Sherlock";
> +    homepage = "https://github.com/TheYahya/enola";

```suggestion
    homepage = "https://github.com/TheYahya/enola";
    changelog = "https://github.com/TheYahya/enola/releases/tag/v${finalAttrs.version}";
```
