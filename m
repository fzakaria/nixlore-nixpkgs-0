From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devpi-server: 6.15.0 -> 6.17.0
Date: Tue, 17 Feb 2026 20:51:32 +0000
Message-ID: <469865.rc2819030673@nixpkgs.nixlore.dev>
In-Reply-To: <469865.patch.74ac585d336f@nixpkgs.nixlore.dev>
References: <469865@nixpkgs.nixlore.dev> <469865.patch.74ac585d336f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469865#discussion_r2819030673
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/devpi-server/default.nix b/pkgs/development/tools/devpi-server/default.nix
> @@ -42,7 +43,7 @@ buildPythonApplication rec {
>      owner = "devpi";
>      repo = "devpi";
>      rev = "server-${version}";

```suggestion
    tag = "server-${finalAttrs.version}";
```
Since you changed to finalAttrs you also need to change this.
