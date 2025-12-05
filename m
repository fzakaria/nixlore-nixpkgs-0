From: "chrispouliot" <chrispouliot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: amdgpu regression causing freezes, fix available upstream
Date: Fri, 05 Dec 2025 02:11:01 +0000
Message-ID: <466945.c3615025231@nixpkgs.nixlore.dev>
In-Reply-To: <466945@nixpkgs.nixlore.dev>
References: <466945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466945#issuecomment-3615025231
X-GitHub-Login: chrispouliot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if this is the same issue I was reporting in the drm repo [here](https://gitlab.freedesktop.org/drm/amd/-/issues/4493)
I could only see "page_flip timeout" in the logs but it sounds identical to my experience. Complete freezing of the entire system until I reboot, both on a 9070 XT and an 890M iGPU.

Do I need to update anything specifically on NixOS for when a new amdgpu firmware comes out, or is that handled normally? I am on stable 25.11 currently.

My logs only seem to have a page_flip timeout so perhaps its a separate issue with the screen / DE freezing.
