From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vja: init at 4.10.1
Date: Mon, 19 Jan 2026 08:26:46 +0000
Message-ID: <481305.rc2703727097@nixpkgs.nixlore.dev>
In-Reply-To: <481305.patch.767ea627ba01@nixpkgs.nixlore.dev>
References: <481305@nixpkgs.nixlore.dev> <481305.patch.767ea627ba01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481305#discussion_r2703727097
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vj/vja/package.nix b/pkgs/by-name/vj/vja/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pname = "vja";
> +  version = "4.10.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitLab {
> +    owner = "ce72";
> +    repo = "vja";
> +    rev = version;

```suggestion
    tag = version;
```
