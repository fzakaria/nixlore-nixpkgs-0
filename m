From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gati: init at 0.8.0
Date: Mon, 16 Mar 2026 23:26:01 +0000
Message-ID: <499145.rc2943538134@nixpkgs.nixlore.dev>
In-Reply-To: <499145.patch.d76232072893@nixpkgs.nixlore.dev>
References: <499145@nixpkgs.nixlore.dev> <499145.patch.d76232072893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499145#discussion_r2943538134
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gati/package.nix b/pkgs/by-name/ga/gati/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  # cli_clipboard requires a display server, unavailable in the sandbox
> +  checkFlags = [ "--skip=app::tests::export_sets_flash_message_on_success" ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A terminal tool for reviewing code, not writing it";

```suggestion
    description = "Terminal tool for reviewing code, not writing it";
```
