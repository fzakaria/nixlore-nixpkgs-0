From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hns: set meta.mainProgram
Date: Sat, 03 Oct 2026 13:56:51 +0000
Message-ID: <569573.rc4173443221@nixpkgs.nixlore.dev>
In-Reply-To: <569573.patch.4c6234ce6ec0@nixpkgs.nixlore.dev>
References: <569573@nixpkgs.nixlore.dev> <569573.patch.4c6234ce6ec0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569573#discussion_r4173443221
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hn/hns/package.nix b/pkgs/by-name/hn/hns/package.nix
> @@ -37,6 +37,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>    meta = {
>      description = "Speech-to-text CLI to transcribe voice from microphone directly to clipboard";
>      homepage = "https://hns-cli.dev";
> +    mainProgram = "hns";
>      license = lib.licenses.mit;

Thanks for the improvement, @opdavies, much appreciated!
Please swap the `mainProgram` and `license` lines, so the meta attributes stay sorted.
```suggestion
    license = lib.licenses.mit;
    mainProgram = "hns";
```
