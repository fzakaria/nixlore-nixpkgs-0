From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadlock-mod-manager: init at 0.10.1
Date: Thu, 13 Nov 2025 19:55:45 +0000
Message-ID: <456702.rc2524751457@nixpkgs.nixlore.dev>
In-Reply-To: <456702.patch.83008f09d9b8@nixpkgs.nixlore.dev>
References: <456702@nixpkgs.nixlore.dev> <456702.patch.83008f09d9b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456702#discussion_r2524751457
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deadlock-mod-manager/package.nix b/pkgs/by-name/de/deadlock-mod-manager/package.nix
> @@ -0,0 +1,135 @@
> [...]
> +  version = "0.10.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Stormix";
> +    repo = "deadlock-modmanager";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-VUiAZxWv6Pt291F4lp0ouafFzB3KwdRrF1niURa/+/s=";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "deadlock-mod-manager";
    repo = "deadlock-mod-manager";
    tag = "v${finalAttrs.version}";
    hash = "sha256-VUiAZxWv6Pt291F4lp0ouafFzB3KwdRrF1niURa/+/s=";
  };
```
https://github.com/stormix/deadlock-modmanager redirects to this repo
