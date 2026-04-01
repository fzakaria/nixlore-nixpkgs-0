From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildkite-agent: 3.89.0 -> 3.121.0
Date: Wed, 01 Apr 2026 16:03:30 +0000
Message-ID: <505717.rc3023068466@nixpkgs.nixlore.dev>
In-Reply-To: <505717.patch.2e6b4af4cd2e@nixpkgs.nixlore.dev>
References: <505717@nixpkgs.nixlore.dev> <505717.patch.2e6b4af4cd2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505717#discussion_r3023068466
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buildkite-agent/package.nix b/pkgs/by-name/bu/buildkite-agent/package.nix
> @@ -14,16 +14,16 @@
> [...]
>    pname = "buildkite-agent";
> -  version = "3.89.0";
> +  version = "3.121.0";
>  
>    src = fetchFromGitHub {
>      owner = "buildkite";
>      repo = "agent";
>      rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
