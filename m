From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.upnpclient: init at 2.0.3
Date: Sun, 24 May 2026 19:00:20 +0000
Message-ID: <521843.rc3295154698@nixpkgs.nixlore.dev>
In-Reply-To: <521843.patch.1ae63d4ca588@nixpkgs.nixlore.dev>
References: <521843@nixpkgs.nixlore.dev> <521843.patch.1ae63d4ca588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521843#discussion_r3295154698
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/upnpclient/default.nix b/pkgs/development/python-modules/upnpclient/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  pname = "upnpclient";
> +  version = "2.0.3";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "flyte";
> +    repo = "upnpclient";
> +    rev = version;

```suggestion
    tag = version;
```
