From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyprland: fail to launch pypr binary
Date: Fri, 28 Nov 2025 22:05:37 +0000
Message-ID: <466040.c3590612074@nixpkgs.nixlore.dev>
In-Reply-To: <466040@nixpkgs.nixlore.dev>
References: <466040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466040#issuecomment-3590612074
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some digging, and I believe the "unknown"'s originate from the hyprland package.
More specific from here: https://github.com/hyprwm/Hyprland/blob/7e1e24fea615503a3cc05218c12b06c1b6cabdc7/CMakeLists.txt#L146
I'll continue looking into how hyprland is packaged
