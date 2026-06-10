From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: migrate to by-name
Date: Wed, 10 Jun 2026 13:52:31 +0000
Message-ID: <529731.rc3388865357@nixpkgs.nixlore.dev>
In-Reply-To: <529731.r4468459343@nixpkgs.nixlore.dev>
References: <529731@nixpkgs.nixlore.dev> <529731.r4468459343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529731#discussion_r3388865357
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/s3/s3cmd/package.nix b/pkgs/by-name/s3/s3cmd/package.nix
> @@ -4,16 +4,16 @@
> [...]
>      repo = "s3cmd";
> -    tag = "v${version}";
> -    sha256 = "sha256-cxwf6+9WFt3U7+JdKRgZxFElD+Dgf2P2VyejHVoiDJk=";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-cxwf6+9WFt3U7+JdKRgZxFElD+Dgf2P2VyejHVoiDJk=";
>    };
>  
>    propagatedBuildInputs = with python3Packages; [

```suggestion
  dependencies = with python3Packages; [
```
