From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch-memory-saver: init at 0.0.9.post1
Date: Tue, 02 Jun 2026 13:06:24 +0000
Message-ID: <527095.rc3341380686@nixpkgs.nixlore.dev>
In-Reply-To: <527095.rc3340907084@nixpkgs.nixlore.dev>
References: <527095@nixpkgs.nixlore.dev> <527095.rc3340907084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527095#discussion_r3341380686
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch-memory-saver/cuda-library-dirs.patch b/pkgs/development/python-modules/torch-memory-saver/cuda-library-dirs.patch
> @@ -0,0 +1,13 @@
> [...]
> +@@ -105,8 +105,8 @@
> +     else:  # cuda
> +         include_dirs = [str((platform_home / 'include').resolve())]
> +         library_dirs = [
> +-            str((platform_home / 'lib64').resolve()),
> +-            str((platform_home / 'lib64/stubs').resolve()),
> ++            str((platform_home / 'lib').resolve()),
> ++            str((platform_home / 'lib/stubs').resolve()),

Oh yes, there are so many workarounds for this issue in the tree... Let's keep that then.
