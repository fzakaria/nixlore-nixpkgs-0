From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastmcp: 3.2.3 -> 3.2.4
Date: Thu, 16 Apr 2026 12:48:21 +0000
Message-ID: <510339.rc3093274088@nixpkgs.nixlore.dev>
In-Reply-To: <510339.patch.2bffbd8db2f7@nixpkgs.nixlore.dev>
References: <510339@nixpkgs.nixlore.dev> <510339.patch.2bffbd8db2f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510339#discussion_r3093274088
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
> @@ -107,6 +107,8 @@
>  
>  - `requireFile` now treats any `message` or `url` argument as a literal string, rather than subjecting it to Bash here-doc expansion.  This allows including strings like `$PWD` in the message without needing to know about and handle the undocumented Bash expansion.
>  
> +- `python3Packaged.fastcmp` has been updated from `2.14.5` to `3.2.4`. Version `3.2.4` includes breaking changes. For more information read the [upgrade guide](https://gofastmcp.com/getting-started/upgrading/from-fastmcp-2).

```suggestion
- `python3Packaged.fastcmp` has been updated from `2.14.5` to `3.2.4`. The 3.0.0 upgrade includes breaking changes. For more information read the [upgrade guide](https://gofastmcp.com/getting-started/upgrading/from-fastmcp-2).
```
