From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-k8s-go: 0.6.0 -> 0.6.1 and remove version check hook
Date: Tue, 09 Dec 2025 08:51:44 +0000
Message-ID: <465524.rc2601663600@nixpkgs.nixlore.dev>
In-Reply-To: <465524.patch.9308c7b2449b@nixpkgs.nixlore.dev>
References: <465524@nixpkgs.nixlore.dev> <465524.patch.9308c7b2449b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465524#discussion_r2601663600
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-k8s-go/package.nix b/pkgs/by-name/mc/mcp-k8s-go/package.nix
> @@ -26,12 +25,6 @@ buildGoModule (finalAttrs: {
>      "-X main.version=${finalAttrs.version}"

Also remove this as it's dead code.

I guess you can substitute this line: https://github.com/strowk/mcp-k8s-go/blob/v0.6.1/main.go#L47
