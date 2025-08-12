From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-init: init at 0.1.0
Date: Tue, 12 Aug 2025 21:45:08 +0000
Message-ID: <433154.rc2271364195@nixpkgs.nixlore.dev>
In-Reply-To: <433154.patch.d0c03e4c5abf@nixpkgs.nixlore.dev>
References: <433154@nixpkgs.nixlore.dev> <433154.patch.d0c03e4c5abf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433154#discussion_r2271364195
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-init/README.md b/pkgs/by-name/ni/nixos-init/README.md
> @@ -0,0 +1,66 @@
> [...]
> +systemd. Everything that can be done later SHOULD be done later (i.e. after
> +systemd has already started). This isn't controversial either, this is the
> +basic principle behind initrds in the first place.
> +
> +Extending this init should be done with care and only when strictly necessary.
> +Extending it should always be a last resort. It is explitly not designed to be
> +extended for third party extensions. I would go so far that all third party
> +extensions should be forbidded.

```suggestion
extensions should be forbidden.
```
