From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sg-323: init at 1.0.1
Date: Tue, 06 Jan 2026 17:31:38 +0000
Message-ID: <477282.rc2665697249@nixpkgs.nixlore.dev>
In-Reply-To: <477282.rc2665685972@nixpkgs.nixlore.dev>
References: <477282@nixpkgs.nixlore.dev> <477282.rc2665685972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477282#discussion_r2665697249
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sg/sg-323/package.nix b/pkgs/by-name/sg/sg-323/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +      "-lXcursor"
> +      "-lXinerama"
> +      "-lXrandr"
> +      "-lXrender"
> +      "-lXtst"
> +      "-lXdmcp"
> +    ]
> +  );

Thanks for your diligence!
I'm sure I'll be packaging more Juce plugins in the future; could you tell me why you suspect this is not needed, so I can learn from it?
