From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] krr: 1.7.1 -> 1.28.0
Date: Thu, 23 Jul 2026 10:59:20 +0000
Message-ID: <502031.rc3637566497@nixpkgs.nixlore.dev>
In-Reply-To: <502031.patch.59337f5954a1@nixpkgs.nixlore.dev>
References: <502031@nixpkgs.nixlore.dev> <502031.patch.59337f5954a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502031#discussion_r3637566497
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prometrix/default.nix b/pkgs/development/python-modules/prometrix/default.nix
> @@ -3,44 +3,47 @@
> [...]
> +  # See https://github.com/robusta-dev/prometrix/issues/8
>    src = fetchFromGitHub {
>      owner = "robusta-dev";
>      repo = "prometrix";
> -    # https://github.com/robusta-dev/prometrix/issues/19
> -    rev = "35128847d46016b88455e0a98f0eeec08d042107";
> -    hash = "sha256-g8ZqgL9ETVwpKLMQS7s7A4GpSGfaFEDLOr8JBvFl2C4=";
> +    rev = "e84d6639226aea5f9ef1ea565d1932bf29807344";

Why duplicate the comment?? Seems like a cheap AI mistake.

```suggestion
  src = fetchFromGitHub {
    owner = "robusta-dev";
    repo = "prometrix";
    # Upstream does not publish tags or releases, see:
    # https://github.com/robusta-dev/prometrix/issues/8
    rev = "35128847d46016b88455e0a98f0eeec08d042107";
    hash = "sha256-g8ZqgL9ETVwpKLMQS7s7A4GpSGfaFEDLOr8JBvFl2C4=";
    rev = "e84d6639226aea5f9ef1ea565d1932bf29807344";
```
