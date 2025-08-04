From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp_202505: init at 20250512.1
Date: Mon, 04 Aug 2025 04:53:15 +0000
Message-ID: <430786.rc2250399593@nixpkgs.nixlore.dev>
In-Reply-To: <430786.patch.9d094a5f8517@nixpkgs.nixlore.dev>
References: <430786@nixpkgs.nixlore.dev> <430786.patch.9d094a5f8517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430786#discussion_r2250399593
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ab/abseil-cpp_202505/package.nix b/pkgs/by-name/ab/abseil-cpp_202505/package.nix
> @@ -0,0 +1,45 @@
> +{

We should do something about the fake abseil-cpp "alias", which now doesn't point to the latest version. 

IMHO it should be removed, and things actually declaring compatibility with 202505 can be moved over.
