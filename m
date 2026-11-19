From: "dvaerum" <dvaerum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cobang: 2.8.0 -> 2.11.1
Date: Thu, 19 Nov 2026 12:34:35 +0000
Message-ID: <588972.rc4628771622@nixpkgs.nixlore.dev>
In-Reply-To: <588972.rc4588442659@nixpkgs.nixlore.dev>
References: <588972@nixpkgs.nixlore.dev> <588972.rc4588442659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588972#discussion_r4628771622
X-GitHub-Login: dvaerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cobang/package.nix b/pkgs/by-name/co/cobang/package.nix
> @@ -49,6 +49,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      libportal-gtk4
>      networkmanager
>      pipewire
> +    librsvg

I was of the understanding that it was a runtime dependency, but did not look too much into it. I have made a new pr https://github.com/NixOS/nixpkgs/pull/590420 because I thing (not sure how) I remember the entire git history for the updated commit so git (with good reason) auto closed my pr 🤷‍♂️
