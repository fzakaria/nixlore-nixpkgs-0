From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluffychat: 2.6.0 -> 2.7.2
Date: Tue, 23 Jun 2026 16:18:13 +0000
Message-ID: <534196.rc3461250512@nixpkgs.nixlore.dev>
In-Reply-To: <534196.patch.94653960ade4@nixpkgs.nixlore.dev>
References: <534196@nixpkgs.nixlore.dev> <534196.patch.94653960ade4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534196#discussion_r3461250512
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluffychat/package.nix b/pkgs/by-name/fl/fluffychat/package.nix
> @@ -105,8 +107,15 @@ flutter341.buildFlutterApplication (
>            inherit (src) passthru;
>  
>            postPatch = ''
> +            # Since we directly supply the binray distribution of libwebrtc instead of letting the builder download it we need to check that we still provide the correct version.

```suggestion
            # Since we directly supply the binary distribution of libwebrtc instead of letting the builder download it we need to check that we still provide the correct version.
```

did you mean binary?
