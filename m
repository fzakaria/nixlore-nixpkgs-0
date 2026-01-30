From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openclaw: init at 2026.2.26
Date: Fri, 30 Jan 2026 21:06:46 +0000
Message-ID: <485407.rc2747985454@nixpkgs.nixlore.dev>
In-Reply-To: <485407.rc2747842308@nixpkgs.nixlore.dev>
References: <485407@nixpkgs.nixlore.dev> <485407.rc2747842308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485407#discussion_r2747985454
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openclaw/package.nix b/pkgs/by-name/op/openclaw/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +      "sha256-PCzuuPWqJW7FfGOTcFi0TKFV6TlPcwjyIQz88tsBgtM="
> +    else
> +      "sha256-P7iHHbnuOMS8dV72FdrZVI7X9yCAYjvuRaCWPqu/Qvs=";
> +
> +  pnpmDeps = fetchPnpmDeps {
> +    inherit (finalAttrs) pname version src;
> +    pnpm = pnpm_10;
> +    fetcherVersion = 1;

Do you know why it's set to 3? What I saw in the docs was to set to 1 and bump over time. Is it just the value we're using in nixpkgs right now?
