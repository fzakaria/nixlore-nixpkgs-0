From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailcat: init at 0.3.0
Date: Sun, 30 Aug 2026 14:35:21 +0000
Message-ID: <556808.rc3889643708@nixpkgs.nixlore.dev>
In-Reply-To: <556808.patch.901f5b979290@nixpkgs.nixlore.dev>
References: <556808@nixpkgs.nixlore.dev> <556808.patch.901f5b979290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556808#discussion_r3889643708
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tailcat/package.nix b/pkgs/by-name/ta/tailcat/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  __darwinAllowLocalNetworking = true;
> +
> +  subPackages = [ "cmd/tailcat" ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

```suggestion
```

see https://github.com/NixOS/nixpkgs/issues/346380

also please check if you need to add -X flags to make sure the version/commit/etc are correctly bundled in to the binary
