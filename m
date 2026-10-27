From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.mcp: 2.2.0 -> 2.3.0
Date: Tue, 27 Oct 2026 06:47:31 +0000
Message-ID: <578499.rc4385845385@nixpkgs.nixlore.dev>
In-Reply-To: <578499.rc4371284884@nixpkgs.nixlore.dev>
References: <578499@nixpkgs.nixlore.dev> <578499.rc4371284884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578499#discussion_r4385845385
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-server-git/package.nix b/pkgs/by-name/mc/mcp-server-git/package.nix
> @@ -31,6 +31,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
>    nativeCheckInputs = with python3Packages; [
>      pytestCheckHook
> +    pytest-asyncio
> +  ];
> +
> +  disabledTests = [
> +    "test_console_script_nonexistent_repository_exits_with_one_line_error"
> +    "test_git_add_nonexistent_file_is_git_error"

I updated it again, planning to merge this by the end of the day if that's OK for you.
If there are further changes to apply to the comments, I'll gladly do them in a follow-up PR.
