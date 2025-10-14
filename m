From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nemorosa: init at 0.3.0
Date: Tue, 14 Oct 2025 09:40:08 +0000
Message-ID: <451915.rc2428539348@nixpkgs.nixlore.dev>
In-Reply-To: <451915.patch.32257c8e85cc@nixpkgs.nixlore.dev>
References: <451915@nixpkgs.nixlore.dev> <451915.patch.32257c8e85cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451915#discussion_r2428539348
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nemorosa/package.nix b/pkgs/by-name/ne/nemorosa/package.nix
> @@ -0,0 +1,59 @@
> +{
> +  lib,
> +  python3,
> +  fetchFromGitHub,
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {

```suggestion
python3Packages.buildPythonApplication rec {
```
