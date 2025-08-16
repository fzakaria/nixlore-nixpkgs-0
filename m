From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] github-to-sops: init at 2.0.0
Date: Sat, 16 Aug 2025 08:34:48 +0000
Message-ID: <433178.rc2280318726@nixpkgs.nixlore.dev>
In-Reply-To: <433178.rc2279652501@nixpkgs.nixlore.dev>
References: <433178@nixpkgs.nixlore.dev> <433178.rc2279652501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433178#discussion_r2280318726
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-to-sops/use-compliant-license-schema.patch b/pkgs/by-name/gi/github-to-sops/use-compliant-license-schema.patch
> @@ -0,0 +1,22 @@
> [...]
> +-]
> +-dependencies = [
> +-
> +-]
> ++authors = [{ name = "Taras Glek" }]
> ++license = "MIT"
> ++dependencies = []
> +

authors and dependencies still don't need to be changed, but they are here. Patches should be minimal.
