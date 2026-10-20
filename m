From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {cp2k,umpire}: fix cuda builds
Date: Tue, 20 Oct 2026 20:28:58 +0000
Message-ID: <576324.c6300776201@nixpkgs.nixlore.dev>
In-Reply-To: <576324@nixpkgs.nixlore.dev>
References: <576324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576324#issuecomment-6300776201
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried checking, but now `sirius` now fails with:
```     
 > CMake Error at src/CMakeLists.txt:107 (set_target_properties):
 >   set_target_properties called with incorrect number of arguments.
 >
 > 
 > -- Could NOT find Doxygen (missing: DOXYGEN_EXECUTABLE)
 > -- Configuring incomplete, errors occurred!
```

(nix-build -A sirius --arg config '{ cudaSupport = true; }')
