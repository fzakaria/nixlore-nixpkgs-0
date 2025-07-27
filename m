From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openfreebuds: init at 0.17.1
Date: Sun, 27 Jul 2025 08:21:53 +0000
Message-ID: <428681.rc2233861711@nixpkgs.nixlore.dev>
In-Reply-To: <428681@nixpkgs.nixlore.dev>
References: <428681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428681#discussion_r2233861711
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-freebuds/package.nix b/pkgs/by-name/op/open-freebuds/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Open source app for HUAWEI FreeBuds (Linux + Windows)";
> +    homepage = "https://github.com/melianmiko/OpenFreebuds";
> +    changelog = "https://github.com/melianmiko/OpenFreebuds/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/melianmiko/OpenFreebuds/blob/${src.rev}/CHANGELOG.md";
    license = lib.licences.gpl3Only;
```
The file link still can be used with non-tag commits
