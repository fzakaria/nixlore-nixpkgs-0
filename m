From: "pilz0" <pilz0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-k8s-go: 0.6.0 -> 0.6.1 and remove version check hook
Date: Tue, 09 Dec 2025 10:06:25 +0000
Message-ID: <465524.rc2601939203@nixpkgs.nixlore.dev>
In-Reply-To: <465524.rc2601663600@nixpkgs.nixlore.dev>
References: <465524@nixpkgs.nixlore.dev> <465524.rc2601663600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465524#discussion_r2601939203
X-GitHub-Login: pilz0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-k8s-go/package.nix b/pkgs/by-name/mc/mcp-k8s-go/package.nix
> @@ -26,12 +25,6 @@ buildGoModule (finalAttrs: {
>      "-X main.version=${finalAttrs.version}"

removed the line; i could substitute the line if thats preferred for nixpkgs
