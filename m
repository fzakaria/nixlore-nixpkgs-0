From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: Disable node20 runtime by default
Date: Wed, 27 May 2026 17:12:10 +0000
Message-ID: <524856.rc3312522745@nixpkgs.nixlore.dev>
In-Reply-To: <524856.rc3311348506@nixpkgs.nixlore.dev>
References: <524856@nixpkgs.nixlore.dev> <524856.rc3311348506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524856#discussion_r3312522745
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-runner/package.nix b/pkgs/by-name/gi/github-runner/package.nix
> @@ -17,7 +17,8 @@
>    runtimeShell,
>    # List of Node.js runtimes the package should support
>    nodeRuntimes ? [
> -    "node20"
> +    # Node.js 20.x has reached EOL and is marked as insecure in Nixpkgs
> +    # "node20"

Then at least do
```suggestion
    # Node.js 20.x has reached EOL and is marked as insecure in Nixpkgs
```
