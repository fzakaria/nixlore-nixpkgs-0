From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/README: explain better why to use a `passthru.updateScript`
Date: Mon, 10 Aug 2026 12:03:14 +0000
Message-ID: <545903.rc3749279825@nixpkgs.nixlore.dev>
In-Reply-To: <545903.rc3748532250@nixpkgs.nixlore.dev>
References: <545903@nixpkgs.nixlore.dev> <545903.rc3748532250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545903#discussion_r3749279825
X-GitHub-Login: doronbehar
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

@jtojnar that line was written in 90074803e6bbb8044d5738be08db11d9e85141fe by you. I just moved it from one part of the file to another - hence the green diff hunk.
