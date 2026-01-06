From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sg-323: init at 1.0.1
Date: Tue, 06 Jan 2026 16:13:33 +0000
Message-ID: <477282.rc2665462603@nixpkgs.nixlore.dev>
In-Reply-To: <477282.patch.30794b05b1b1@nixpkgs.nixlore.dev>
References: <477282@nixpkgs.nixlore.dev> <477282.patch.30794b05b1b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477282#discussion_r2665462603
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sg/sg-323/package.nix b/pkgs/by-name/sg/sg-323/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +
> +  meta = {
> +    description = "Ursa Major Stargate 323 reverb plugin";
> +    homepage = "https://github.com/tiagolr/SG-323";
> +    changelog = "https://github.com/tiagolr/SG-323/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ magnetophon ];
> +    mainProgram = "SG-323";

The install phase doesn't seem to create `$out/bin/SG-323`, unless I'm missing something.
