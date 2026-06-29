From: "chocoblocko9" <chocoblocko9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tdlib-purple: init at 2.1.1
Date: Mon, 29 Jun 2026 18:41:48 +0000
Message-ID: <536731.rc3493943893@nixpkgs.nixlore.dev>
In-Reply-To: <536731.patch.1e81f43b1fec@nixpkgs.nixlore.dev>
References: <536731@nixpkgs.nixlore.dev> <536731.patch.1e81f43b1fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536731#discussion_r3493943893
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/tdlib-purple/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/tdlib-purple/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  pname = "tdlib-purple";
> +  version = "1.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "adrighem";
> +    repo = "tdlib-purple";
> +    rev = "tdlib-purple-v${version}";
> +    sha256 = "sha256-H7fb/kYSjplrazwMbqQD9uLVUadIsn+O810G4Qhx6Rk=";

```suggestion
    hash = "sha256-H7fb/kYSjplrazwMbqQD9uLVUadIsn+O810G4Qhx6Rk=";
```
