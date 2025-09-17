From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vo1ded-panel: init at 1.0.0
Date: Wed, 17 Sep 2025 19:46:10 +0000
Message-ID: <443840.rc2356602551@nixpkgs.nixlore.dev>
In-Reply-To: <443840.patch.dfcffff83333@nixpkgs.nixlore.dev>
References: <443840@nixpkgs.nixlore.dev> <443840.patch.dfcffff83333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443840#discussion_r2356602551
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vo1ded-panel/package.nix b/pkgs/by-name/vo/vo1ded-panel/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Vo1dSh4d0w";
> +    repo = "vo1ded-panel";
> +    rev = "3fabccbb55836a6779ce3b690214c26c5720bda4";
> +    hash = "sha256-9A/hK1iS11No6kqwnOsz9w5/9k5i/rCQ9299YI8V9SE=";
> +  };
> +
> +  dependencies = [

```suggestion
  strictDeps = true;
  dependencies = [
```
