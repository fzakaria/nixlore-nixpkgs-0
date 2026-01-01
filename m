From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtualgamepad-pc: init at 0.4.1
Date: Thu, 01 Jan 2026 03:32:34 +0000
Message-ID: <473749.rc2656064786@nixpkgs.nixlore.dev>
In-Reply-To: <473749.patch.cab00655696e@nixpkgs.nixlore.dev>
References: <473749@nixpkgs.nixlore.dev> <473749.patch.cab00655696e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473749#discussion_r2656064786
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/virtualgamepad-pc/package.nix b/pkgs/by-name/vi/virtualgamepad-pc/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  pname = "virtualgamepad-pc";
> +  version = "0.4.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "kitswas";
> +    repo = "VirtualGamePad-PC";
> +    tag = "v${finalAttrs.version}";
> +    sha256 = "sha256-lE/0ucdeShL3RRlKh4UmrlHdajQpQqO2/SA/NwLi0ZM=";

```suggestion
    hash = "sha256-lE/0ucdeShL3RRlKh4UmrlHdajQpQqO2/SA/NwLi0ZM=";
```
