From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode-browse: init at 0.1.5
Date: Mon, 09 Nov 2026 18:47:29 +0000
Message-ID: <585097.rc4516594984@nixpkgs.nixlore.dev>
In-Reply-To: <585097.patch.d928d9c94ca0@nixpkgs.nixlore.dev>
References: <585097@nixpkgs.nixlore.dev> <585097.patch.d928d9c94ca0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585097#discussion_r4516594984
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode-browse/package.nix b/pkgs/by-name/op/opencode-browse/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  meta = {
> +    description = "MCP server and CLI for automating a signed-in Chromium browser";
> +    homepage = "https://github.com/anomalyco/browse";
> +    changelog = "https://github.com/anomalyco/browse/releases/tag/v${finalAttrs.version}";
> +    license = with lib.licenses; [
> +      mit
> +      asl20
> +      isc

I can only see an MIT licence in the upstream repo, where do these come from ?
