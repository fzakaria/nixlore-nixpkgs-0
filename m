From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-badger: init at 1.2.0
Date: Tue, 26 Aug 2025 10:51:13 +0000
Message-ID: <436769.rc2300596563@nixpkgs.nixlore.dev>
In-Reply-To: <436769.patch.1c0aac8ebdb3@nixpkgs.nixlore.dev>
References: <436769@nixpkgs.nixlore.dev> <436769.patch.1c0aac8ebdb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436769#discussion_r2300596563
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fosrl-badger/package.nix b/pkgs/by-name/fo/fosrl-badger/package.nix
> @@ -0,0 +1,26 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +}:
> +
> +fetchFromGitHub rec {

```suggestion
fetchTraefikPlugin {
```
