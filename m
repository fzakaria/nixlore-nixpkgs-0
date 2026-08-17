From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udp514-journal: new package and module - forwarding remote logs to journal.
Date: Mon, 17 Aug 2026 00:18:48 +0000
Message-ID: <461073.rc3793182419@nixpkgs.nixlore.dev>
In-Reply-To: <461073.patch.f1935fe4c975@nixpkgs.nixlore.dev>
References: <461073@nixpkgs.nixlore.dev> <461073.patch.f1935fe4c975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461073#discussion_r3793182419
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udp514-journal/package.nix b/pkgs/by-name/ud/udp514-journal/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "udp514-journal";
> +  version = "0.3.0-0-g1ab7c988fadc";
> +
> +  src = fetchFromGitHub {
> +    owner = "eworm-de";
> +    repo = "udp514-journal";
> +    rev = finalAttrs.version;

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning

```suggestion
  version = "0.3.0";

  src = fetchFromGitHub {
    owner = "eworm-de";
    repo = "udp514-journal";
    tag = finalAttrs.version;
```
