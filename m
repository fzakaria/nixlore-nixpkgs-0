From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] venator: init at 1.0.4
Date: Sat, 26 Jul 2025 12:01:41 +0000
Message-ID: <428403.rc2232868362@nixpkgs.nixlore.dev>
In-Reply-To: <428403.patch.d734dad0af7c@nixpkgs.nixlore.dev>
References: <428403@nixpkgs.nixlore.dev> <428403.patch.d734dad0af7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428403#discussion_r2232868362
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/venator/package.nix b/pkgs/by-name/ve/venator/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    webkitgtk_4_1
> +  ];
> +
> +  cargoHash = "sha256-OLtWDJuK9fXbpjUfidLP2nKdD49cWmqWI92bhV29054=";
> +  buildAndTestSubdir = "venator-app/src-tauri";
> +  npmRoot = "venator-app";
> +
> +  meta = with lib; {

```suggestion
  meta = {
    description = "A desktop app for viewing logs and traces from OpenTelemetry and the Rust tracing ecosystem";
    homepage = "https://github.com/kmdreko/venator";
    license = licenses.mit;
    mainProgram = "venator";
    maintainers = with maintainers; [ frankp ];
```
