From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rocmPackages.hipblaslt
Date: Sun, 12 Oct 2025 04:23:34 +0000
Message-ID: <449880.c3393911952@nixpkgs.nixlore.dev>
In-Reply-To: <449880@nixpkgs.nixlore.dev>
References: <449880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449880#issuecomment-3393911952
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're already building hipblaslt from the monorepo to pick up build system improvements, they haven't improved TensileCreateLibrary between the sha we're on and HEAD.
