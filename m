From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amd-debug-tools: init at 0.2.8
Date: Tue, 26 Aug 2025 01:19:31 +0000
Message-ID: <436966.rc2299485351@nixpkgs.nixlore.dev>
In-Reply-To: <436966.r3153496790@nixpkgs.nixlore.dev>
References: <436966@nixpkgs.nixlore.dev> <436966.r3153496790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436966#discussion_r2299485351
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amd-debug-tools/default.nix b/pkgs/by-name/am/amd-debug-tools/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  version = "0.2.7";
> +in
> +python3Packages.buildPythonApplication {
> +  pname = "amd-debug-tools";
> +  version = version;
> +  format = "pyproject";
> +
> +  nativeBuildInputs = with python3Packages; [

```suggestion
  build-system = with python3Packages; [
```
