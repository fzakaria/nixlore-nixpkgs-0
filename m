From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-vibe: 2.24.0 -> 2.24.3
Date: Thu, 20 Aug 2026 20:09:22 +0000
Message-ID: <554469.rc3824979233@nixpkgs.nixlore.dev>
In-Reply-To: <554469.rc3824592322@nixpkgs.nixlore.dev>
References: <554469@nixpkgs.nixlore.dev> <554469.rc3824592322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554469#discussion_r3824979233
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
> @@ -149,9 +149,15 @@ python3Packages.buildPythonApplication (finalAttrs: {
>    versionCheckKeepEnvironment = [ "HOME" ];
>  
>    disabledTests = [
> +    "test_idle_skill_fires_telemetry"
> +    "test_separate_git_dir_linked_worktree_cannot_infer_primary_root"
> +    "test_separate_git_dir_uses_primary_worktree_root"
> +    "test_skill_without_args_does_not_add_extra_text"
> +

I'm not sure.  I can open an issue with upstream if that's OK
