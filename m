From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream: 2.5.0 -> 2.6.0
Date: Wed, 12 Nov 2025 13:03:08 +0000
Message-ID: <450036.rc2518229289@nixpkgs.nixlore.dev>
In-Reply-To: <450036.patch.57123ce8c8f4@nixpkgs.nixlore.dev>
References: <450036@nixpkgs.nixlore.dev> <450036.patch.57123ce8c8f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450036#discussion_r2518229289
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
> @@ -21,28 +21,16 @@
> [...]
>      tag = version;
> -    hash = "sha256-/kGmAHx10//iVeqLXwcIWNI9FGIi0LlNJW+s6v0yU3Q=";
> +    hash = "sha256-2Z+s0dQB85MBO06llhIEO3jwWfL53n74S28ENHcbe/Q=";
>    };
>  
> -  # FIXME: To be removed in v2.6.0 of Buildstream.
> -  patches = [
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
