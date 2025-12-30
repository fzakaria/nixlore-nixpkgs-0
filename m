From: "Detegr" <Detegr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hid-fanatecff: Init at 0.2.2
Date: Tue, 30 Dec 2025 14:39:36 +0000
Message-ID: <434560.rc2653147180@nixpkgs.nixlore.dev>
In-Reply-To: <434560.patch.0faf4787f665@nixpkgs.nixlore.dev>
References: <434560@nixpkgs.nixlore.dev> <434560.patch.0faf4787f665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434560#discussion_r2653147180
X-GitHub-Login: Detegr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hid-fanatecff/default.nix b/pkgs/os-specific/linux/hid-fanatecff/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  version = "0.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "gotzl";
> +    repo = "hid-fanatecff";
> +    tag = finalAttrs.version;
> +    hash = "sha256-M2jm8pyxHRiswV4iJEawo57GkJ2XOclIo3NxEFgK+q0=";
> +  };

I would like this change to be merged. A new version of the module has been released since the latest change to this PR, so attaching a suggestion to update that.

```suggestion
  version = "0.2.2";

  src = fetchFromGitHub {
    owner = "gotzl";
    repo = "hid-fanatecff";
    tag = finalAttrs.version;
    hash = "sha256-aVuTnrxw7zWMZ1U21DUKDvcYlIp7iHJHaX8ijmUd/TE=";
  };
```
