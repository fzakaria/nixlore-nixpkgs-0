From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ouroboros-ai: init at 0.51.1
Date: Fri, 14 Aug 2026 06:51:34 +0000
Message-ID: <551171.rc3781692100@nixpkgs.nixlore.dev>
In-Reply-To: <551171.patch.d487ed05f72c@nixpkgs.nixlore.dev>
References: <551171@nixpkgs.nixlore.dev> <551171.patch.d487ed05f72c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551171#discussion_r3781692100
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/ouroboros-ai/package.nix b/pkgs/by-name/ou/ouroboros-ai/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  # The test suite drives agent runtimes and writes to a real state directory,
> +  # so it is not usable in the sandbox. Check the entry points instead.
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "ouroboros" ];
> +
> +  meta = {
> +    description = "Pins an acceptance spec and omits its verify command and expected output from the worker contract";

Call me crazy, this description makes no sense to me.  Maybe you can add a concise description to explain what the package does and move the rest to `longDescription` instead?
