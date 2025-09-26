From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hgrep: init at 0.3.8
Date: Fri, 26 Sep 2025 22:13:33 +0000
Message-ID: <440858.rc2383589452@nixpkgs.nixlore.dev>
In-Reply-To: <440858.patch.9fc608e17192@nixpkgs.nixlore.dev>
References: <440858@nixpkgs.nixlore.dev> <440858.patch.9fc608e17192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440858#discussion_r2383589452
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hg/hgrep/package.nix b/pkgs/by-name/hg/hgrep/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pname = "hgrep";
> +  version = "0.3.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "rhysd";
> +    repo = "hgrep";
> +    tag = "v${version}";
> +    sha256 = "sha256-GcV6tZLhAtBE0/husOqZ3Gib9nXXg7kcxrNp9IK0eTo=";

```suggestion
    hash = "sha256-GcV6tZLhAtBE0/husOqZ3Gib9nXXg7kcxrNp9IK0eTo=";
```
