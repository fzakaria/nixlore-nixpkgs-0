From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] oterm: 0.14.7 -> 0.26.0 + shell completions
Date: Fri, 30 Oct 2026 00:02:52 +0000
Message-ID: <567684.rc4419153340@nixpkgs.nixlore.dev>
In-Reply-To: <567684.patch.1446f01b9ad4@nixpkgs.nixlore.dev>
References: <567684@nixpkgs.nixlore.dev> <567684.patch.1446f01b9ad4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567684#discussion_r4419153340
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastmcp-slim/default.nix b/pkgs/development/python-modules/fastmcp-slim/default.nix
> @@ -18,9 +18,10 @@
>    google-genai,
>    griffelib,
>    httpx,
> +  joserfc,
>    jsonref,
>    jsonschema-path,
> -  mcp,
> +  mcp_1,

```suggestion
  mcp,
```
I was told we cannot do this and must do a local override in the final package
