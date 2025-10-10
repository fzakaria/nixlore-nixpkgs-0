From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-texture-tools: fix build with CMake 4
Date: Fri, 10 Oct 2025 08:23:55 +0000
Message-ID: <450600.c3388826200@nixpkgs.nixlore.dev>
In-Reply-To: <450600@nixpkgs.nixlore.dev>
References: <450600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450600#issuecomment-3388826200
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is still broken for me on x86_64-linux with
>
> ```
> CMake Error at extern/libsquish-1.15/CMakeLists.txt:14 (CMAKE_MINIMUM_REQUIRED):
>   Compatibility with CMake < 3.5 has been removed from CMake.
> 
>   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
>   to tell CMake that the project requires at least <min> but has been updated
>   to work with policies introduced by <max> or earlier.
> 
>   Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
> 
> 
> -- Configuring incomplete, errors occurred!
> ```
>
> it seems you need to patch this file too

Thanks, should be fixed now.
