From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] discord-rpc: fix build with CMake 4; various: disable discord-rpc
Date: Thu, 09 Oct 2025 13:32:08 +0000
Message-ID: <449212.c3385914130@nixpkgs.nixlore.dev>
In-Reply-To: <449212@nixpkgs.nixlore.dev>
References: <449212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449212#issuecomment-3385914130
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It appears PL doesn't use the nixpkgs version of the library at runtime at all. PL actually downloads its own precompiled version of the lib to /home/$USER/.local/share/parallel-launcher/plugins and dlopens that one at runtime instead.

Is this the only thing that PL downloads? Because if yes, then it would be good to patch it out/disable it during build to use discord-rpc from system if there's an option.
