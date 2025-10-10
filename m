From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libopenglrecorder: fix for CMake v4
Date: Fri, 10 Oct 2025 08:56:59 +0000
Message-ID: <449888.c3388960664@nixpkgs.nixlore.dev>
In-Reply-To: <449888@nixpkgs.nixlore.dev>
References: <449888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449888#issuecomment-3388960664
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey this is actually the **better** fix than https://github.com/NixOS/nixpkgs/pull/449352 IMO. libopenglrecorder is using `unstable-` style versioning, and the bump from 2020-08-13 to 2025-10-07 is actually just a *single* commit (the cmake4 build fix commit) -- there looks to be 0 extra risk fixing this with a version update v.s. cherry picking.

i'll fixup #449352 while i'm here & let @OPNA2608 make the call though.
