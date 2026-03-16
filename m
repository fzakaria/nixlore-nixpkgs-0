From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cclip: init at 3.3.1
Date: Mon, 16 Mar 2026 22:52:01 +0000
Message-ID: <498889.rc2943419469@nixpkgs.nixlore.dev>
In-Reply-To: <498889.patch.8cc4961b4b38@nixpkgs.nixlore.dev>
References: <498889@nixpkgs.nixlore.dev> <498889.patch.8cc4961b4b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498889#discussion_r2943419469
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cclip/package.nix b/pkgs/by-name/cc/cclip/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  pname = "cclip";
> +  version = "3.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "heather7283";
> +    repo = "cclip";
> +    rev = finalAttrs.version;
> +    sha256 = "sha256-rjDCYag0aG9mZuwzWNS5z/CzeEtpdjc9iMypKqIZK60=";

```suggestion
    hash = "sha256-rjDCYag0aG9mZuwzWNS5z/CzeEtpdjc9iMypKqIZK60=";
```
