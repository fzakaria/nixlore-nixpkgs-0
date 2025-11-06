From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] toml-test: init at 1.6.0; taplo: add test
Date: Thu, 06 Nov 2025 01:17:07 +0000
Message-ID: <458692.rc2496699810@nixpkgs.nixlore.dev>
In-Reply-To: <458692.rc2493283527@nixpkgs.nixlore.dev>
References: <458692@nixpkgs.nixlore.dev> <458692.rc2493283527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458692#discussion_r2496699810
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/toml-test/package.nix b/pkgs/by-name/to/toml-test/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  meta = {
> +    description = "Language agnostic test suite for TOML parsers ";
> +    homepage = "https://github.com/toml-lang/toml-test";
> +    changelog = "https://github.com/toml-lang/toml-test/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [
> +      yzx9

Thanks for your review! I’ve resolved your suggestions, and I’m happy to co-maintain the package with you!
