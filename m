From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rocmPackages: 7.0.2 -> 7.1.1
Date: Wed, 21 Jan 2026 03:15:14 +0000
Message-ID: <481349.c3775937523@nixpkgs.nixlore.dev>
In-Reply-To: <481349@nixpkgs.nixlore.dev>
References: <481349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481349#issuecomment-3775937523
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, as far as I know that's a linux-firmware issue and not related to the ROCm version. #472914 was expected to resolve it (but I guess doesn't work since that should've reached you if you updated unstable recently)

You might want to try older kernel and older firmware, and if you find a combination that works you could post that info on the amdgpu issue you linked on freedesktop.

I think ROCm/ROCm#5844 is tracking the same thing you're seeing.
