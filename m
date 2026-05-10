From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.filesystem.listFilesRecursiveCond: init
Date: Sun, 10 May 2026 13:04:55 +0000
Message-ID: <481379.rc3214887838@nixpkgs.nixlore.dev>
In-Reply-To: <481379.patch.1d35fb2f1b42@nixpkgs.nixlore.dev>
References: <481379@nixpkgs.nixlore.dev> <481379.patch.1d35fb2f1b42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481379#discussion_r3214887838
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -241,6 +242,66 @@ in
> [...]
> +
> +    `dir`
> +
> +    : The path to recursively list files from
> +
> +    `condition`
> +
> +    : The condition to be called on the filename of each regular file

Present tense. Describe:

`The condition is a function that receives the filename as argument and returns a boolean`
