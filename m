From: "jordycoding" <jordycoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] leantime: init with module at 3.6.2
Date: Thu, 12 Feb 2026 20:07:46 +0000
Message-ID: <487681.rc2800838838@nixpkgs.nixlore.dev>
In-Reply-To: <487681.rc2778049020@nixpkgs.nixlore.dev>
References: <487681@nixpkgs.nixlore.dev> <487681.rc2778049020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487681#discussion_r2800838838
X-GitHub-Login: jordycoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leantime/storage.patch b/pkgs/by-name/le/leantime/storage.patch
> @@ -0,0 +1,69 @@
> +diff --git a/app/Core/Application.php b/app/Core/Application.php
> +index 5fecfd9af..97a3a6ff2 100644
> +--- a/app/Core/Application.php

Ow that was not intentional. Probably my editor auto formatting on save
