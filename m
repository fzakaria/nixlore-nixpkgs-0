From: "u3kkasha" <u3kkasha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antigravity-cli: init at 1.0.2
Date: Sun, 24 May 2026 09:44:54 +0000
Message-ID: <523246.rc3294217598@nixpkgs.nixlore.dev>
In-Reply-To: <523246.rc3294210281@nixpkgs.nixlore.dev>
References: <523246@nixpkgs.nixlore.dev> <523246.rc3294210281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523246#discussion_r3294217598
X-GitHub-Login: u3kkasha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-cli/package.nix b/pkgs/by-name/an/antigravity-cli/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    else
> +      throw "Unsupported system: ${stdenv.hostPlatform.system}";
> +
> +  # Version and platform-specific data retrieved from Google's manifests
> +  version = "1.0.2";
> +
> +  sources = {
> +    "linux-amd64" = {

Done! Using standard Nix system strings as keys now.
