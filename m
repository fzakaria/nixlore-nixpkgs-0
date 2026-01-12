From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mysql-shell: 8.4.6 -> 8.4.8, mysql-shell-innovation: 9.4.0 -> 9.6.0
Date: Mon, 12 Jan 2026 05:21:27 +0000
Message-ID: <465893.c3736931911@nixpkgs.nixlore.dev>
In-Reply-To: <465893@nixpkgs.nixlore.dev>
References: <465893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465893#issuecomment-3736931911
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some context here.

> -- CURL_VERSION (system) is 8.16
> -- RAPIDJSON_INCLUDE_DIR /nix/var/nix/builds/nix-86204-377643222/mysql/extra/rapidjson/include
> -- RAPIDJSON_MAJOR_VERSION is 1
> -- RAPIDJSON_MINOR_VERSION is 1
> -- Looking for fido.h
> -- Looking for fido.h - found
> -- FIDO_VERSION (system) is 1.16.0
> CMake Error at CMakeLists.txt:2043 (MESSAGE):
>   WITH_ICU=system is not compatible with Homebrew boost
> MySQL depends on boost_1_84_0 with a set of patches.
> 
> 
> Including headers from /opt/homebrew/include will break the build.
> 
> 
> Please use WITH_ICU=bundled
> 
> 
> or do 'brew uninstall boost' or 'brew unlink boost'
> 
> 
> -- Configuring incomplete, errors occurred!
