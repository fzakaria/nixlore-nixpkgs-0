From: "jordycoding" <jordycoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] leantime: init with module at 3.6.2
Date: Tue, 10 Feb 2026 11:12:15 +0000
Message-ID: <487681.rc2787339992@nixpkgs.nixlore.dev>
In-Reply-To: <487681.rc2778049020@nixpkgs.nixlore.dev>
References: <487681@nixpkgs.nixlore.dev> <487681.rc2778049020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487681#discussion_r2787339992
X-GitHub-Login: jordycoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leantime/storage.patch b/pkgs/by-name/le/leantime/storage.patch
> @@ -0,0 +1,69 @@
> +diff --git a/app/Core/Application.php b/app/Core/Application.php
> +index 5fecfd9af..97a3a6ff2 100644
> +--- a/app/Core/Application.php

The storage patch? Because by default leantime writes to the install directory, which in this case is the nix store and thus readonly. The patch changes it to a path defined by an environment variable set in the module
