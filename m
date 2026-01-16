From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcardgen: init at v0.10.0
Date: Fri, 16 Jan 2026 04:50:04 +0000
Message-ID: <480053.rc2696899502@nixpkgs.nixlore.dev>
In-Reply-To: <480053.patch.3b24a2eb54b3@nixpkgs.nixlore.dev>
References: <480053@nixpkgs.nixlore.dev> <480053.patch.3b24a2eb54b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480053#discussion_r2696899502
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tc/tcardgen/package.nix b/pkgs/by-name/tc/tcardgen/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pname = "tcardgen";
> +  version = "0.10.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Ladicle";
> +    repo = "tcardgen";
> +    tag = "v${version}";
> +    sha256 = "sha256-q0w1NAE+Du1CbdmiAQ5oP4GOLvqI5hUboRUdYWl9vN8=";

```suggestion
    hash = "sha256-q0w1NAE+Du1CbdmiAQ5oP4GOLvqI5hUboRUdYWl9vN8=";
```
