From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quien: init at 0.12.0
Date: Thu, 10 Sep 2026 13:31:04 +0000
Message-ID: <561716.rc3979578364@nixpkgs.nixlore.dev>
In-Reply-To: <561716.patch.688bb54cca92@nixpkgs.nixlore.dev>
References: <561716@nixpkgs.nixlore.dev> <561716.patch.688bb54cca92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561716#discussion_r3979578364
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quien/package.nix b/pkgs/by-name/qu/quien/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  vendorHash = "sha256-7gP6eN+lF90kSltQMHkVTTanogEAtbLnENdZTF9f98c=";
> +
> +  subPackages = [ "." ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

```suggestion
```
-s implies -w in recent go versions
