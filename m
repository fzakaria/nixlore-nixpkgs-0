From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zapret2: init at 0.9.5
Date: Mon, 13 Apr 2026 13:14:21 +0000
Message-ID: <501874.rc3073214868@nixpkgs.nixlore.dev>
In-Reply-To: <501874.patch.fc5e671ac81e@nixpkgs.nixlore.dev>
References: <501874@nixpkgs.nixlore.dev> <501874.patch.fc5e671ac81e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501874#discussion_r3073214868
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zapret2/package.nix b/pkgs/by-name/za/zapret2/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [
> +    libcap
> +    libmnl
> +    libnfnetlink
> +    libnetfilter_queue
> +    ipset
> +    systemd

```suggestion
    systemdLibs
```
Can we use the libs only?
