From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Rename maintainer `bpeetz` to `soispha`
Date: Sat, 07 Nov 2026 10:36:25 +0000
Message-ID: <583818.rc4501326878@nixpkgs.nixlore.dev>
In-Reply-To: <583818.patch.75e395f19d83@nixpkgs.nixlore.dev>
References: <583818@nixpkgs.nixlore.dev> <583818.patch.75e395f19d83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583818#discussion_r4501326878
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -27765,6 +27757,13 @@
>      githubId = 7116239;
>      keys = [ { fingerprint = "E067 520F 5EF2 C175 3F60  50C0 BA46 725F 6A26 7442"; } ];
>    };
> +  soispha  = {

```suggestion
  soispha = {
```
The format check complains about an extra whitespace. LGTM otherwise
