From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uutils-{tar,login,hostname}: init
Date: Fri, 16 Jan 2026 18:22:02 +0000
Message-ID: <478872.c3761262741@nixpkgs.nixlore.dev>
In-Reply-To: <478872@nixpkgs.nixlore.dev>
References: <478872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478872#issuecomment-3761262741
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you add `meta.mainProgram` (where applicable) please? Also, consider adding
> 
> ```nix
> nativeInstallCheckInputs = [
>   versionCheckHook
> ];
> doInstallCheck = true;
> ```
> 
> where applicable.

The unstable version cannot perform version checking; hostname and login contain multiple executable files.
