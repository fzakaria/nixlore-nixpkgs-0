From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add upmpdcli (and dependencies)
Date: Sun, 05 Oct 2025 04:28:50 +0000
Message-ID: <438210.rc2404268379@nixpkgs.nixlore.dev>
In-Reply-To: <438210.patch.931797cb38ee@nixpkgs.nixlore.dev>
References: <438210@nixpkgs.nixlore.dev> <438210.patch.931797cb38ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438210#discussion_r2404268379
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libupnpp/package.nix b/pkgs/by-name/li/libupnpp/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "https://framagit.org/medoc92/libupnpp.git";
> +    rev = "libupnpp-v${version}";
> +    sha256 = "sha256-duLmy9Vxh6/IAo/mZlX/VbqFQaXTpgN3nYFUMSn784E=";
> +  };
> +
> +  nativeBuildInputs = [

See comment about `nativeBuildInputs` and `buildInputs`
