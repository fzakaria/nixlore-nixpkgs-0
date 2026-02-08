From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] objection: init at 1.12.3
Date: Sun, 08 Feb 2026 05:21:03 +0000
Message-ID: <436279.rc2778592973@nixpkgs.nixlore.dev>
In-Reply-To: <436279.patch.0d0230faad1c@nixpkgs.nixlore.dev>
References: <436279@nixpkgs.nixlore.dev> <436279.patch.0d0230faad1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436279#discussion_r2778592973
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objection/package.nix b/pkgs/by-name/ob/objection/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  python3,
> +  fetchPypi,
> +  frida-tools,
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "objection";
> +  version = "1.11.0";

There's a new version [1.12.3](https://github.com/sensepost/objection/releases/tag/1.12.3)
