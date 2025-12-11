From: "MaxHearnden" <MaxHearnden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALVR: Errors with 'Failed to create VAAPI encoder'
Date: Thu, 11 Dec 2025 02:02:28 +0000
Message-ID: <469740.c3639710667@nixpkgs.nixlore.dev>
In-Reply-To: <469740@nixpkgs.nixlore.dev>
References: <469740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469740#issuecomment-3639710667
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An error like that might mean that you need to add VAAPI drivers to `hardware.graphics.extraPackages`. For example, to get ALVR to work on my system (RTX 3060) I need to add `pkgs.intel-media-driver` and `pkgs.nvidia-vaapi-driver`. What graphics are you trying to use for ALVR?
