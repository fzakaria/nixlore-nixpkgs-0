From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazyhetzner: init at 0.0.4
Date: Mon, 18 Aug 2025 09:55:16 +0000
Message-ID: <434661.rc2281907691@nixpkgs.nixlore.dev>
In-Reply-To: <434661.patch.52ef4abcc13d@nixpkgs.nixlore.dev>
References: <434661@nixpkgs.nixlore.dev> <434661.patch.52ef4abcc13d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434661#discussion_r2281907691
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazyhetzner/package.nix b/pkgs/by-name/la/lazyhetzner/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    hash = "sha256-P+uFN8mtD/C1sitGVfSLAu75EjiIfjDTwL85TLMW2Ek=";
> +  };
> +
> +  vendorHash = "sha256-g+HWDhMNrPUsszmosClthEHS60Cp7zjt+50Jt9zqfTE=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

looking at the [release ci](https://github.com/grammeaway/lazyhetzner/blob/3a64a2a2e2f8c10ebf73f725243dbffe57f22e0d/.github/workflows/release.yml#L74) they seem to add version info

this currently leads to this output
```console
$ lazyhetzner version
awsbreeze version: nightly
commit: unknown
built at: unknown
```
