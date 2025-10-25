From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] rocmPackages: clean up, reduce closure sizes
Date: Sat, 25 Oct 2025 02:05:19 +0000
Message-ID: <444860.c3445475861@nixpkgs.nixlore.dev>
In-Reply-To: <444860@nixpkgs.nixlore.dev>
References: <444860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444860#issuecomment-3445475861
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @LunNova! This PR unfortunately causes Davinci Resolve to hang loading projects when `hardware.amdgpu.opencl.enable = true;`. Reverting atop nixos-unstable resolves. See discussion, elaboration, and reproduction steps in https://github.com/NixOS/nixpkgs/issues/448456#issuecomment-3445474839.
