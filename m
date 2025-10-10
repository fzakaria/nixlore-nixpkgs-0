From: "erichelgeson" <erichelgeson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picotool: 2.1.1 -> 2.2.0-a4
Date: Fri, 10 Oct 2025 18:58:57 +0000
Message-ID: <450680.c3391873494@nixpkgs.nixlore.dev>
In-Reply-To: <450680@nixpkgs.nixlore.dev>
References: <450680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450680#issuecomment-3391873494
X-GitHub-Login: erichelgeson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea where this `/nix/store/18b7b7sa8bnnldjzdf70b41zzga0qfn3-source/CMakeLists.txt:23` file is coming from - just has a hash and i dont see output of how it came to be. It is not the CMake file from picotool. Guidance appreciated.
```
-- Configuring incomplete, errors occurred!
error: Cannot build '/nix/store/kfgknbmp9r9dgq1wf1fzrncc6k7nrvc0-picotool-2.1.1.drv'.
Reason: builder failed with exit code 1.
Output paths:
/nix/store/a2bg1bgz7f2phr6zvlz6vih0n50bpx7k-picotool-2.1.1
Last 25 log lines:
>   Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
>   command to set the policy and suppress this warning.
> This warning is for project developers.  Use -Wno-dev to suppress it.
>
> CMake Warning (dev) at CMakeLists.txt:107 (add_custom_command):
>   Exactly one of PRE_BUILD, PRE_LINK, or POST_BUILD must be given.  Assuming
>   POST_BUILD to preserve backward compatibility.
>
>   Policy CMP0175 is not set: add_custom_command() rejects invalid arguments.
>   Run "cmake --help-policy CMP0175" for policy details.  Use the cmake_policy
>   command to set the policy and suppress this warning.
> This warning is for project developers.  Use -Wno-dev to suppress it.
>
> -- Using the single-header code from /build/source/lib/nlohmann_json/single_include/
> CMake Error at /nix/store/18b7b7sa8bnnldjzdf70b41zzga0qfn3-source/CMakeLists.txt:23 (cmake_minimum_required):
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
```
