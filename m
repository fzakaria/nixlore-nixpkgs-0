From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildBazelPackage: don't gzip deps tarball
Date: Sun, 08 Mar 2026 11:15:04 +0000
Message-ID: <497817.rc2901696790@nixpkgs.nixlore.dev>
In-Reply-To: <497817.patch.5517af77e556@nixpkgs.nixlore.dev>
References: <497817@nixpkgs.nixlore.dev> <497817.patch.5517af77e556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497817#discussion_r2901696790
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perf_data_converter/package.nix b/pkgs/by-name/pe/perf_data_converter/package.nix
> @@ -39,7 +39,7 @@ buildBazelPackage {
>      hash =
>        {
>          aarch64-linux = "sha256-GvuOEQfzPF5J75TRlEc4oDiXXUN4G3fMfRhMDmg3FL0=";

```suggestion
        aarch64-linux = "sha256-Pm7iSGO3Ij3bbII/7oWqucTeg8cw6P/FV8/GMcTMyhQ=";
```
