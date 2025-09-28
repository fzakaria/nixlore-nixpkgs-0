From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level/release.nix: add jobs for packages rebuilt by enableRocm
Date: Sun, 28 Sep 2025 19:48:41 +0000
Message-ID: <446976.rc2386301589@nixpkgs.nixlore.dev>
In-Reply-To: <446976@nixpkgs.nixlore.dev>
References: <446976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446976#discussion_r2386301589
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/release-rocm-attrPaths.json b/pkgs/development/rocm-modules/6/release-rocm-attrPaths.json
> @@ -0,0 +1,557 @@
> +[

Make the script add a hint how the result was generated.
