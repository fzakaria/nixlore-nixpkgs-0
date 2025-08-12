From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] github-to-sops: init at 2.0.0
Date: Tue, 12 Aug 2025 19:53:18 +0000
Message-ID: <433178.rc2271029341@nixpkgs.nixlore.dev>
In-Reply-To: <433178.patch.12312b94c439@nixpkgs.nixlore.dev>
References: <433178@nixpkgs.nixlore.dev> <433178.patch.12312b94c439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433178#discussion_r2271029341
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-to-sops/package.nix b/pkgs/by-name/gi/github-to-sops/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Tool for managing infrastructure secrets in git repositories using SOPS and GitHub SSH keys";
> +    homepage = "https://github.com/tarasglek/github-to-sops";
> +    license = licenses.mit;
> +    mainProgram = "github-to-sops";
> +    maintainers = with maintainers; [ typedrat ];
> +    platforms = platforms.all;

```suggestion
```

You don't need this, buildPythonApplication adds a default for you (equal to the Python interpreter's platforms).
