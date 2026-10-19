From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taskwarrior{2,3}: misc small changes
Date: Mon, 19 Oct 2026 17:26:26 +0000
Message-ID: <575978.rc4316784615@nixpkgs.nixlore.dev>
In-Reply-To: <575978.rc4314014834@nixpkgs.nixlore.dev>
References: <575978@nixpkgs.nixlore.dev> <575978.rc4314014834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575978#discussion_r4316784615
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taskwarrior3/package.nix b/pkgs/by-name/ta/taskwarrior3/package.nix
> @@ -20,6 +20,7 @@
>  
>    # nativeCheckInputs
>    python3,
> +  libfaketime,

I've definitely seen the log from https://github.com/GothenburgBitFactory/taskwarrior/blob/3419d5ba1e6a780fbbb0a8d68d8fd31e675c1bf8/test/basetest/task.py#L300 being dropped by the Taskwarrior builds, and I can't immediately see why I'm not seeing it now!
