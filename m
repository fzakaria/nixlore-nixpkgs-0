From: "jakob1379" <jakob1379@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: add optional runtime tool dependencies
Date: Mon, 18 May 2026 05:25:40 +0000
Message-ID: <521332.rc3256517782@nixpkgs.nixlore.dev>
In-Reply-To: <521332.rc3255380340@nixpkgs.nixlore.dev>
References: <521332@nixpkgs.nixlore.dev> <521332.rc3255380340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521332#discussion_r3256517782
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -18,6 +27,14 @@
>    writableTmpDirAsHomeHook,
>    writeDarwinBundle,
>    xcbuild,
> +  enableAzureDevOps ? false,

Is this ok?

```nix
  enableAzureDevOps ? false,
  azure-cli,
  azure-cli-extensions,
  enableBitbucket ? false,
  bitbucket-cli,
  enableClaude ? false,
  claude-code,
  enableCodex ? true,
  codex,
  enableGit ? true,
  git,
  enableGitHub ? true,
  gh,
  enableGitLab ? false,
  glab,
  enableJujutsu ? false,
  jujutsu,
  ```
