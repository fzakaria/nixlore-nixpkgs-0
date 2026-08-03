From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] command-code: init at 1.19.0
Date: Mon, 03 Aug 2026 11:47:54 +0000
Message-ID: <548781.rc3703593712@nixpkgs.nixlore.dev>
In-Reply-To: <548781.patch.e18db7b9facd@nixpkgs.nixlore.dev>
References: <548781@nixpkgs.nixlore.dev> <548781.patch.e18db7b9facd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548781#discussion_r3703593712
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/command-code/package.nix b/pkgs/by-name/co/command-code/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  dontNpmBuild = true;
> +
> +  meta = {
> +    description = "Coding agent that continuously learns your coding taste";
> +    homepage = "https://commandcode.ai/";
> +    downloadPage = "https://www.npmjs.com/package/command-code";
> +    changelog = "https://github.com/CommandCodeAI/command-code/blob/main/CHANGELOG.md";

I know this is incorrect, since the change log file is in the npm source but not in the GitHub (closed-source)  repository
