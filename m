From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openbao-agent: init
Date: Mon, 05 Oct 2026 10:24:36 +0000
Message-ID: <557353.rc4182963425@nixpkgs.nixlore.dev>
In-Reply-To: <557353.patch.376babb2a30f@nixpkgs.nixlore.dev>
References: <557353@nixpkgs.nixlore.dev> <557353.patch.376babb2a30f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557353#discussion_r4182963425
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vault-agent.nix b/nixos/modules/services/security/vault-agent.nix
> @@ -68,6 +68,8 @@ let
>                        upstreamDocs =
>                          if flavour == "vault-agent" then
>                            "https://developer.hashicorp.com/vault/docs/agent#configuration-file-options"
> +                        else if flavour == "openbao-agent" then
> +                          "https://openbao.org/docs/agent/"

```suggestion
                          "https://openbao.org/docs/agent-and-proxy/agent/"
```
