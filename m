From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yaziPlugins.recycle-bin: init at 1.0.0
Date: Wed, 20 Aug 2025 02:28:17 +0000
Message-ID: <435142.rc2286827421@nixpkgs.nixlore.dev>
In-Reply-To: <435142.patch.b2782b4176d0@nixpkgs.nixlore.dev>
References: <435142@nixpkgs.nixlore.dev> <435142.patch.b2782b4176d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435142#discussion_r2286827421
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/plugins/recycle-bin/default.nix b/pkgs/by-name/ya/yazi/plugins/recycle-bin/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  pname = "recycle-bin.yazi";
> +  version = "1.0.0-unstable-2025-08-20";
> +
> +  src = fetchFromGitHub {
> +    owner = "uhs-robert";
> +    repo = "recycle-bin.yazi";
> +    rev = "3f36069567b4602f841f2377c5f182f9a2480dea";
> +    hash = "sha256-1z92wbadcnljj019b1r89l38zyd0nnpm22m269502drbj65grlkz";

Are you sure this hash is correct? Try removing it, like this:

```suggestion
    hash = "";
```
Then, save the file and run the build again. It will fail, but Nix will give you the correct hash, which you can then paste here.
