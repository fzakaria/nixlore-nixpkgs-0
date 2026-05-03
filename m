From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-cli: build from source and 0.14.2 -> 0.14.3
Date: Sun, 03 May 2026 17:34:22 +0000
Message-ID: <515962.rc3178501418@nixpkgs.nixlore.dev>
In-Reply-To: <515962.patch.8b6f1f024b15@nixpkgs.nixlore.dev>
References: <515962@nixpkgs.nixlore.dev> <515962.patch.8b6f1f024b15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515962#discussion_r3178501418
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-cli/libsignal-jni.nix b/pkgs/by-name/si/signal-cli/libsignal-jni.nix
> @@ -0,0 +1,78 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  pname = "libsignal-jni";
> +  version = "0.90.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "signalapp";
> +    repo = "libsignal";
> +    rev = "v0.90.0";

```suggestion
    tag = "v0.90.0";
```
