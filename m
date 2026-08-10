From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/README: explain better why to use a `passthru.updateScript`
Date: Mon, 10 Aug 2026 10:12:20 +0000
Message-ID: <545903.rc3748532250@nixpkgs.nixlore.dev>
In-Reply-To: <545903.patch.9ac8839b3b44@nixpkgs.nixlore.dev>
References: <545903@nixpkgs.nixlore.dev> <545903.patch.9ac8839b3b44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545903#discussion_r3748532250
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -913,103 +913,216 @@ stdenv.mkDerivation {
> [...]
> +##### `supportedFeatures` (list, optional)
> +
> +A list of the extra features the script supports.
> +Below is a description of each of these features.
> +
> +###### `commit`
> +
> +This feature allows update scripts to *ask* `update.nix` to create Git commits.

`update.nix` will create Git commits if and only if invoked with `--arg commit true`. This feature just allows the update script declare its intention to `update.nix` to customize what those commits will contain using stdout.
