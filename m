From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] markdownfmt: init at 1.1-unstable-2023-10-25
Date: Sun, 08 Nov 2026 07:53:22 +0000
Message-ID: <572543.rc4505482438@nixpkgs.nixlore.dev>
In-Reply-To: <572543.patch.b19aaad56d7e@nixpkgs.nixlore.dev>
References: <572543@nixpkgs.nixlore.dev> <572543.patch.b19aaad56d7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572543#discussion_r4505482438
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/markdownfmt/package.nix b/pkgs/by-name/ma/markdownfmt/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Markdown formatter. Like gofmt, but for markdown";
> +    homepage = "https://github.com/shurcooL/markdownfmt";
> +    license = lib.licenses.mit;
> +    mainProgram = "markdownfmt";
> +    maintainers = with lib.maintainer; [

```suggestion
    maintainers = with lib.maintainers; [
```
