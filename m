From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zorite: init at 0.13.0
Date: Mon, 02 Nov 2026 20:01:56 +0000
Message-ID: <539400.rc4447113948@nixpkgs.nixlore.dev>
In-Reply-To: <539400.patch.d68804da1f58@nixpkgs.nixlore.dev>
References: <539400@nixpkgs.nixlore.dev> <539400.patch.d68804da1f58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539400#discussion_r4447113948
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zorite/package.nix b/pkgs/by-name/zo/zorite/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Local-first, Markdown daily-journal desktop app with wiki-links, whiteboards, and PDF annotation";
> +    homepage = "https://github.com/packetThrower/zorite";
> +    changelog = "https://github.com/packetThrower/zorite/blob/v${finalAttrs.version}/CHANGELOG.md";

`changelog = "https://github.com/packetThrower/zorite/blob/${finalAttrs.src.tag}/CHANGELOG.md";`
