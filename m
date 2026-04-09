From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: build with nvshmem support
Date: Thu, 09 Apr 2026 21:37:36 +0000
Message-ID: <508278.c4217717015@nixpkgs.nixlore.dev>
In-Reply-To: <508278@nixpkgs.nixlore.dev>
References: <508278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508278#issuecomment-4217717015
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless there are known incompatibilities / issues seems more sensible to have this follow the cudaSupport toggle and avoid introducing a new flag that can rot. Not too familiar with the cuda platform stuff - is it unavailable for the jetson/arm sbc stuff?
