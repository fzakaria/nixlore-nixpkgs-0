From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] talosctl: 1.10.7 -> 1.11.0
Date: Tue, 09 Sep 2025 11:46:45 +0000
Message-ID: <440870.rc2333222520@nixpkgs.nixlore.dev>
In-Reply-To: <440870.patch.096fd16d57be@nixpkgs.nixlore.dev>
References: <440870@nixpkgs.nixlore.dev> <440870.patch.096fd16d57be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440870#discussion_r2333222520
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/talosctl/package.nix b/pkgs/by-name/ta/talosctl/package.nix
> @@ -8,16 +8,16 @@
> [...]
> +  version = "1.11.0";
>  
>    src = fetchFromGitHub {
>      owner = "siderolabs";
>      repo = "talos";
>      tag = "v${version}";
> -    hash = "sha256-ve10wLoPVvZQKyzJVxtTTPCwDg9s+2Z06g2fwzm46mk=";
> +    hash = "sha256-MORn1HUerHHI3o0lmXamx5D7JI8y5z7MDn7z5+QmNhs=";

```suggestion
    hash = "sha256-G+su1Udkp/IqsU9/TWcEQO4MY8iGC+QM39eMeBUSaDs=";
```
