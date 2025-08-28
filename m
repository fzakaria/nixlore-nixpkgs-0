From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kb-python: init at 0.30.1
Date: Thu, 28 Aug 2025 20:34:52 +0000
Message-ID: <438016.rc2308483609@nixpkgs.nixlore.dev>
In-Reply-To: <438016.patch.6d1408124701@nixpkgs.nixlore.dev>
References: <438016@nixpkgs.nixlore.dev> <438016.patch.6d1408124701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438016#discussion_r2308483609
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kb/kb-python/package.nix b/pkgs/by-name/kb/kb-python/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  pname = "kb-python";
> +  version = "0.29.5";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    repo = "kb_python";
> +    owner = "pachterlab";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
