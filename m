From: "imcvampire" <imcvampire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-switch: init at 3.15.0
Date: Fri, 29 May 2026 15:20:58 +0000
Message-ID: <524489.rc3325285466@nixpkgs.nixlore.dev>
In-Reply-To: <524489.rc3325252256@nixpkgs.nixlore.dev>
References: <524489@nixpkgs.nixlore.dev> <524489.rc3325252256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524489#discussion_r3325285466
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cc-switch/package.nix b/pkgs/by-name/cc/cc-switch/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +    "--bin"
> +    "cc-switch"
> +    "--features=tauri/custom-protocol"
> +  ];
> +
> +  # Proxy startup test binds to a local address; the darwin sandbox blocks
> +  # this unless local networking is explicitly permitted.
> +  __darwinAllowLocalNetworking = true;

In some other packages, it's enabled instead of skipping the test. 

Could you point to any docs/convention that we should skip test?
