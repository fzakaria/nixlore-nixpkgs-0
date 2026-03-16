From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerbolyze: 3.1.9 -> 3.2.0
Date: Mon, 16 Mar 2026 04:10:10 +0000
Message-ID: <500277.rc2938040891@nixpkgs.nixlore.dev>
In-Reply-To: <500277.rc2937936778@nixpkgs.nixlore.dev>
References: <500277@nixpkgs.nixlore.dev> <500277.rc2937936778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500277#discussion_r2938040891
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gerbolyze/package.nix b/pkgs/by-name/ge/gerbolyze/package.nix
> @@ -58,20 +58,9 @@ python3Packages.buildPythonApplication rec {
>      python-slugify
>      lxml
>      gerbonara
> +    resvg-wasi

Ah, I haven't had time to look at what is in the 3.2.0 release. Previously `resvg` was enough, and marginally faster. I'll have to see if it can be made optional or if it is now a requirement. I'll open an issue upstream asking. Otherwise this looks fine.
