From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tdarr: add missing options, fix major propagation bug
Date: Sun, 28 Jun 2026 16:28:58 +0000
Message-ID: <506201.rc3488183586@nixpkgs.nixlore.dev>
In-Reply-To: <506201.patch.8c66bf04962d@nixpkgs.nixlore.dev>
References: <506201@nixpkgs.nixlore.dev> <506201.patch.8c66bf04962d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506201#discussion_r3488183586
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tdarr/tdarr.md b/nixos/modules/services/misc/tdarr/tdarr.md
> @@ -43,13 +43,22 @@ To run node(s) connecting to a remote server:
> [...]
>  }
>  ```
>  
> +::: {.note}
> +`serverIP` and `serverPort` must match the host and port in `serverURL`.
> +Although these fields are deprecated upstream in favour of `serverURL`, the
> +node binary still uses them for internal API calls.  Without them the node
> +falls back to `0.0.0.0` and cannot reach the server.

```suggestion
Although these fields are deprecated upstream in favour of `serverURL`, the node binary still uses them for internal API calls.
Without them the node falls back to `0.0.0.0` and cannot reach the server.
```
