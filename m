From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cline: init at 3.0.65
Date: Fri, 02 Oct 2026 06:09:19 +0000
Message-ID: <568905.rc4163283903@nixpkgs.nixlore.dev>
In-Reply-To: <568905.rc4153141314@nixpkgs.nixlore.dev>
References: <568905@nixpkgs.nixlore.dev> <568905.rc4153141314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568905#discussion_r4163283903
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cline/package.nix b/pkgs/by-name/cl/cline/package.nix
> @@ -0,0 +1,286 @@
> [...]
> +          "package.json",
> +          JSON.stringify(
> +            { name: "cline-runtime", private: true, dependencies },
> +            null,
> +            2,
> +          ) + "\n",
> +        );
> +        EOF

I took a different approach and now it is not necessary.
