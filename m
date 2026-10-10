From: "johnhamelink" <johnhamelink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wtfi2: init at version 0.6.0
Date: Sat, 10 Oct 2026 18:53:57 +0000
Message-ID: <572491.rc4238810033@nixpkgs.nixlore.dev>
In-Reply-To: <572491.rc4238519145@nixpkgs.nixlore.dev>
References: <572491@nixpkgs.nixlore.dev> <572491.rc4238519145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572491#discussion_r4238810033
X-GitHub-Login: johnhamelink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wt/wtfi2/package.nix b/pkgs/by-name/wt/wtfi2/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ];
> +
> +  __structuredAttrs = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Live, visual network-path diagnostic that pinpoints exactly where your Wi-Fi connection dies - and how to fix it.";

Thanks, I removed the fullstop at the end of the sentence. I think the other points on that list don't apply, but feel free to let me know if you disagree.
