From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: add tmpFs option
Date: Sun, 11 Oct 2026 14:13:08 +0000
Message-ID: <572731.rc4241883119@nixpkgs.nixlore.dev>
In-Reply-To: <572731.patch.6505abb2249d@nixpkgs.nixlore.dev>
References: <572731@nixpkgs.nixlore.dev> <572731.patch.6505abb2249d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572731#discussion_r4241883119
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -219,6 +219,26 @@ let
> [...]
> +          type = types.attrsOf (types.listOf types.str);
> +          default = { };
> +          description = ''
> +            Attribute set of container paths to mount into a tmpfs.
> +
> +            Mount options for tmpfs may be passed in as a list for each path.
> +            For the full list of options, refer to the
> +            [docker engine documentation](https://docs.docker.com/engine/storage/tmpfs/).

```suggestion
            [Docker engine documentation](https://docs.docker.com/engine/storage/tmpfs/).
```
