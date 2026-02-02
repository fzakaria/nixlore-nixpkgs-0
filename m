From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec-blocklist-import: init at 3.7.1
Date: Mon, 02 Feb 2026 16:07:25 +0000
Message-ID: <486054.rc2755100077@nixpkgs.nixlore.dev>
In-Reply-To: <486054.patch.a5e0eedf0cc3@nixpkgs.nixlore.dev>
References: <486054@nixpkgs.nixlore.dev> <486054.patch.a5e0eedf0cc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486054#discussion_r2755100077
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crowdsec-blocklist-import/package.nix b/pkgs/by-name/cr/crowdsec-blocklist-import/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +      - Need curated, lower-noise blocklists
> +      - Want the official 25k-100k+ threat feed with 5-minute updates
> +    '';
> +    homepage = "https://github.com/wolffcatskyy/crowdsec-blocklist-import";
> +    changelog = "https://github.com/wolffcatskyy/crowdsec-blocklist-import/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    mainProgram = "crowdsec-blocklist-import";
> +    maintainers = with lib.maintainers; [ gaelj ];

if you want, you cant add me here as well
