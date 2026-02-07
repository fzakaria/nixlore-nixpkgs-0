From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] leantime: init with module at 3.6.2
Date: Sat, 07 Feb 2026 20:42:07 +0000
Message-ID: <487681.rc2778049020@nixpkgs.nixlore.dev>
In-Reply-To: <487681.patch.1764da561948@nixpkgs.nixlore.dev>
References: <487681@nixpkgs.nixlore.dev> <487681.patch.1764da561948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487681#discussion_r2778049020
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leantime/storage.patch b/pkgs/by-name/le/leantime/storage.patch
> @@ -0,0 +1,69 @@
> +diff --git a/app/Core/Application.php b/app/Core/Application.php
> +index 5fecfd9af..97a3a6ff2 100644
> +--- a/app/Core/Application.php

Out of curiosity why do we need this?
