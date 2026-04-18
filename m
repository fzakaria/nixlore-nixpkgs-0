From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easylpac: init at 0.8.0.2
Date: Sat, 18 Apr 2026 10:16:51 +0000
Message-ID: <511079.rc3104994649@nixpkgs.nixlore.dev>
In-Reply-To: <511079.patch.76ac4c0d624c@nixpkgs.nixlore.dev>
References: <511079@nixpkgs.nixlore.dev> <511079.patch.76ac4c0d624c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511079#discussion_r3104994649
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/easylpac/package.nix b/pkgs/by-name/ea/easylpac/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +buildGoModule rec {
> +  pname = "easylpac";
> +  version = "0.8.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "creamlike1024";
> +    repo = "EasyLPAC";
> +    rev = version;

```suggestion
    tag = version;
```
