From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: add dx alias
Date: Sat, 31 Jan 2026 09:11:44 +0000
Message-ID: <484647.rc2749237497@nixpkgs.nixlore.dev>
In-Reply-To: <484647.rc2738619774@nixpkgs.nixlore.dev>
References: <484647@nixpkgs.nixlore.dev> <484647.rc2738619774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484647#discussion_r2749237497
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
> @@ -8,6 +8,7 @@
>    yq,
>    protobuf,
>    installShellFiles,
> +  makeWrapper,

Thanks, it works. Updated the PR.
