From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Waterfox: init 6.6.3
Date: Thu, 02 Oct 2025 23:56:56 +0000
Message-ID: <448095.rc2400419615@nixpkgs.nixlore.dev>
In-Reply-To: <448095.patch.b66907c9c844@nixpkgs.nixlore.dev>
References: <448095@nixpkgs.nixlore.dev> <448095.patch.b66907c9c844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448095#discussion_r2400419615
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waterfox/package.nix b/pkgs/by-name/wa/waterfox/package.nix
> @@ -0,0 +1,210 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Privacy-focused, multi-platform web browser";
> +    homepage = "https://www.waterfox.net/";
> +    license = lib.licenses.mpl20;
> +    platforms = [ "x86_64-linux" ];
> +    maintainers = with lib.maintainers; [

FWIW, per `pkgs/README.md`:

> Any security-critical fast-moving package such as Chrome or Firefox (or their forks) must have at least one active committer among the maintainers. This ensures no critical fixes are delayed unnecessarily, endangering unsuspecting users.
