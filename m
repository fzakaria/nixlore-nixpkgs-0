From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-cli: build from source and 0.14.2 -> 0.14.3
Date: Fri, 08 May 2026 10:06:40 +0000
Message-ID: <515962.rc3207939774@nixpkgs.nixlore.dev>
In-Reply-To: <515962.patch.8b6f1f024b15@nixpkgs.nixlore.dev>
References: <515962@nixpkgs.nixlore.dev> <515962.patch.8b6f1f024b15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515962#discussion_r3207939774
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-cli/libsignal-jni.nix b/pkgs/by-name/si/signal-cli/libsignal-jni.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +    protobuf
> +    perl # needed by boring-sys/BoringSSL
> +    jdk # for JNI headers
> +    git # needed by boring-sys build script

```suggestion
    gitMinimal # needed by boring-sys build script
```
