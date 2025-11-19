From: "gnuvalerie" <gnuvalerie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitchrevived: init
Date: Wed, 19 Nov 2025 21:17:18 +0000
Message-ID: <463239.rc2543596692@nixpkgs.nixlore.dev>
In-Reply-To: <463239.rc2543579933@nixpkgs.nixlore.dev>
References: <463239@nixpkgs.nixlore.dev> <463239.rc2543579933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463239#discussion_r2543596692
X-GitHub-Login: gnuvalerie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nitchrevived/package.nix b/pkgs/by-name/ni/nitchrevived/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    rev = "b7a35f5e70a11508ef48329cdaf2693353365bf9";
> +    sha256 = "sha256-5Ig0GQNn01bL15wJh8bRY2mJzZHeR+1YCyf0qoDuWpY=";
> +  };
> +
> +  nativeBuildInputs = [ nim ];
> +
> +  buildPhase = ''
> +    find src -type f -name '*.nim' -exec sed -i 's/exitcode/exitCode/g' {} +

Uhh i will fix it once i would get time, since school is taking some time of mines rn. Its temp fix
