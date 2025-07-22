From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pff-tools: init at 0-unstable-2025-07-22
Date: Tue, 22 Jul 2025 12:58:34 +0000
Message-ID: <427431.rc2222455228@nixpkgs.nixlore.dev>
In-Reply-To: <427431.patch.59c51fb43385@nixpkgs.nixlore.dev>
References: <427431@nixpkgs.nixlore.dev> <427431.patch.59c51fb43385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427431#discussion_r2222455228
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pf/pff-tool/package.nix b/pkgs/by-name/pf/pff-tool/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Command-line tools to process PFF files";
> +    homepage = "https://github.com/avranju/pff-tools";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ d3vil0p3r ];
> +    mainProgram = "pff-cli";

Have you tried adding `versionCheckHook`?
