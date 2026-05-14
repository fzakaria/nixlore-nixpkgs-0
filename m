From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quetre: init at 8.0.0-unstable-2025-11-06
Date: Thu, 14 May 2026 19:04:40 +0000
Message-ID: <519190.rc3243633491@nixpkgs.nixlore.dev>
In-Reply-To: <519190.rc3243579514@nixpkgs.nixlore.dev>
References: <519190@nixpkgs.nixlore.dev> <519190.rc3243579514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519190#discussion_r3243633491
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quetre/package.nix b/pkgs/by-name/qu/quetre/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  meta = {
> +    description = "Libre frontend for Quora";
> +    longDescription = ''
> +      Efficient and privacy-focused alternative web frontend for Quora,
> +      providing a clean interface for reading questions and answers.
> +    '';
> +    homepage = "https://quetre.iket.me";
> +    changelog = "https://github.com/zyachel/quetre/blob/main/CHANGELOG.md";

Why use tags when it has a real changelog?
