From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coolify-cli: init at 1.4.0
Date: Wed, 18 Mar 2026 12:56:49 +0000
Message-ID: <500295.rc2953261911@nixpkgs.nixlore.dev>
In-Reply-To: <500295.patch.267cdcb4251e@nixpkgs.nixlore.dev>
References: <500295@nixpkgs.nixlore.dev> <500295.patch.267cdcb4251e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500295#discussion_r2953261911
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coolify-cli/package.nix b/pkgs/by-name/co/coolify-cli/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/coollabsio/coolify-cli/internal/version.version=${version}"
> +  ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
[Tracking issue: remove with lib from meta](https://github.com/NixOS/nixpkgs/issues/371862)
