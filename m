From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitre-attack-navigator: init at 0-unstable-2025-08-25
Date: Tue, 27 Oct 2026 20:08:13 +0000
Message-ID: <437050.rc4393573131@nixpkgs.nixlore.dev>
In-Reply-To: <437050.patch.2b7cb86d91c4@nixpkgs.nixlore.dev>
References: <437050@nixpkgs.nixlore.dev> <437050.patch.2b7cb86d91c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437050#discussion_r4393573131
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mitre-attack-navigator/package.nix b/pkgs/by-name/mi/mitre-attack-navigator/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "mitre-attack-navigator";
> +  version = "0-unstable-2025-08-25";
> +
> +  src = fetchFromGitHub {
> +    owner = "Athena-OS";
> +    repo = "mitre-attack-navigator";

repo return 404: https://github.com/Athena-OS/mitre-attack-navigator
