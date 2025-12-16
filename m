From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goldentests: init at 1.4.1
Date: Tue, 16 Dec 2025 02:28:56 +0000
Message-ID: <469410.rc2621527153@nixpkgs.nixlore.dev>
In-Reply-To: <469410.patch.c8abee8e75f5@nixpkgs.nixlore.dev>
References: <469410@nixpkgs.nixlore.dev> <469410.patch.c8abee8e75f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469410#discussion_r2621527153
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goldentests/package.nix b/pkgs/by-name/go/goldentests/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "A golden file testing library for rust ";
> +    mainProgram = "goldentests";
> +    homepage = "https://github.com/jfecher/golden-tests";
> +    changelog = "https://github.com/jfecher/golden-tests/blob/${src.rev}/CHANGELOG.md";
> +    license = licenses.mit;

```suggestion
  meta = {
    description = "A golden file testing library for rust ";
    mainProgram = "goldentests";
    homepage = "https://github.com/jfecher/golden-tests";
    changelog = "https://github.com/jfecher/golden-tests/blob/${src.rev}/CHANGELOG.md";
    license = lib.licenses.mit;
```
