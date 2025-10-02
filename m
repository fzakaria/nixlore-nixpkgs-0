From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flow-state: init at 1.0.3
Date: Thu, 02 Oct 2025 20:17:44 +0000
Message-ID: <448005.rc2399960505@nixpkgs.nixlore.dev>
In-Reply-To: <448005.patch.6fb516bb8dba@nixpkgs.nixlore.dev>
References: <448005@nixpkgs.nixlore.dev> <448005.patch.6fb516bb8dba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448005#discussion_r2399960505
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flow-state/package.nix b/pkgs/by-name/fl/flow-state/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "flow_state";
> +  version = "1.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "Stan-breaks";
> +    repo = pname;

```suggestion
    repo = "flow_state";
```
https://github.com/NixOS/nixpkgs/issues/277994
