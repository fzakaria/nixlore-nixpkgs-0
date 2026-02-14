From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nacrypt: init at 1.2.1
Date: Sat, 14 Feb 2026 21:08:22 +0000
Message-ID: <490286.rc2807928828@nixpkgs.nixlore.dev>
In-Reply-To: <490286.patch.709f29ec356b@nixpkgs.nixlore.dev>
References: <490286@nixpkgs.nixlore.dev> <490286.patch.709f29ec356b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490286#discussion_r2807928828
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nacrypt/package.nix b/pkgs/by-name/na/nacrypt/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +clangStdenv.mkDerivation (finalAttrs: {
> +  pname = "nacrypt";
> +  version = "1.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "basicallygit";
> +    repo = "nacrypt";
> +    rev = "77d1639b467aa3fe328b46e37adb61c085ddeb82";

```suggestion
    tag = finalAttrs.version;
```
