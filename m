From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prometheus-adguard-exporter: init at 1.2.1
Date: Mon, 02 Mar 2026 11:13:27 +0000
Message-ID: <489129.rc2871847812@nixpkgs.nixlore.dev>
In-Reply-To: <489129.patch.7778092585dc@nixpkgs.nixlore.dev>
References: <489129@nixpkgs.nixlore.dev> <489129.patch.7778092585dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489129#discussion_r2871847812
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-adguard-exporter/package.nix b/pkgs/by-name/pr/prometheus-adguard-exporter/package.nix
> @@ -0,0 +1,41 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +, nixosTests
> +,
> +}:

```suggestion
{
  lib,
  buildGoModule,
  fetchFromGitHub,
  nixosTests,
}:
```
