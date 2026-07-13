From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pygraphviz: unbreak on Darwin
Date: Mon, 13 Jul 2026 21:01:17 +0000
Message-ID: <541182.rc3574118558@nixpkgs.nixlore.dev>
In-Reply-To: <541182.rc3567164967@nixpkgs.nixlore.dev>
References: <541182@nixpkgs.nixlore.dev> <541182.rc3567164967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541182#discussion_r3574118558
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphviz/package.nix b/pkgs/by-name/gr/graphviz/package.nix
> @@ -22,6 +22,7 @@
>    libxrender,
>    python3,
>    withXorg ? true,
> +  withQuartz ? false,

Yes, that's why I said in my PR description that "I'll handle the master -> staging-next -> staging merge conflicts." :)
