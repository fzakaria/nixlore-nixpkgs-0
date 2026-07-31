From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-update-notifier: init at 0.9.2
Date: Fri, 31 Jul 2026 05:39:28 +0000
Message-ID: <547638.rc3688293323@nixpkgs.nixlore.dev>
In-Reply-To: <547638.patch.9d679babecae@nixpkgs.nixlore.dev>
References: <547638@nixpkgs.nixlore.dev> <547638.patch.9d679babecae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547638#discussion_r3688293323
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-update-notifier/package.nix b/pkgs/by-name/ni/nixos-update-notifier/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  version = "0.9.0";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "stuckj";
> +    repo = "nixos-update-notifier";
> +    tag = "v0.9.0";

```suggestion
    tag = "v${finalAttrs.version}";
```
