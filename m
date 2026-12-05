From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powermanga: unbreak on darwin
Date: Sat, 05 Dec 2026 12:22:03 +0000
Message-ID: <596685.c7437889619@nixpkgs.nixlore.dev>
In-Reply-To: <596685@nixpkgs.nixlore.dev>
References: <596685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596685#issuecomment-7437889619
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I'm updating powermanga in https://github.com/NixOS/nixpkgs/pull/597910 that switches to CMake/SDL2 and fixes darwin build, so it does not need this PR change anymore. If this PR is merged first it should be fine, as it can also be backported easily.
