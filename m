From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: unbreak on darwin
Date: Sun, 05 Apr 2026 20:01:56 +0000
Message-ID: <506652.rc3037291204@nixpkgs.nixlore.dev>
In-Reply-To: <506652.patch.a5fba1777467@nixpkgs.nixlore.dev>
References: <506652@nixpkgs.nixlore.dev> <506652.patch.a5fba1777467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506652#discussion_r3037291204
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
> @@ -6,7 +6,9 @@
>    jq,
>    makeWrapper,

I think you should use `makeBinaryWrapper`, especially for a better compatibility on `darwin`
