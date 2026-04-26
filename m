From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/python: document fixed-point arguments (#271387)
Date: Sun, 26 Apr 2026 14:01:45 +0000
Message-ID: <477149.rc3143589583@nixpkgs.nixlore.dev>
In-Reply-To: <477149.patch.f8f04a972e3c@nixpkgs.nixlore.dev>
References: <477149@nixpkgs.nixlore.dev> <477149.patch.f8f04a972e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477149#discussion_r3143589583
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -207,6 +207,61 @@ following are specific to `buildPythonPackage`:
> [...]
> +
> +Both `buildPythonPackage` and `buildPythonApplication` support [fixed-point arguments](#chap-build-helpers-finalAttrs), similar to `stdenv.mkDerivation`.
> +This allows you to reference the final attributes of the derivation.
> +
> +Instead of using `rec`:
> +
> +```nix
> +buildPythonPackage rec {

```suggestion
{
  buildPythonPackage,
  fetchPypi,
}:
buildPythonPackage rec {
```
