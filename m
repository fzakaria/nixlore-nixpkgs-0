From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] htb-toolkit: init at 1.0.0
Date: Thu, 08 Oct 2026 12:06:42 +0000
Message-ID: <571504.rc4218692927@nixpkgs.nixlore.dev>
In-Reply-To: <571504.patch.a9ab6ed67204@nixpkgs.nixlore.dev>
References: <571504@nixpkgs.nixlore.dev> <571504.patch.a9ab6ed67204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571504#discussion_r4218692927
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/htb-toolkit/package.nix b/pkgs/by-name/ht/htb-toolkit/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  openvpn,
> +  gzip,
> +  killall,
> +}:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "htb-toolkit";
> +  version = "0-unstable-2026-07-14";

Doesn't match the guidelines currently. Should be fixed after reverting the drop PR.

```suggestion
  version = "1.0.0-unstable-2026-07-14";
```

Tags were requests approx 2.5 years ago: https://github.com/Athena-OS/htb-toolkit/issues/3
