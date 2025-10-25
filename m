From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/plymouth: not able to start display manager with boot.plymouth enabled
Date: Sat, 25 Oct 2025 17:58:45 +0000
Message-ID: <431207.c3446975014@nixpkgs.nixlore.dev>
In-Reply-To: <431207@nixpkgs.nixlore.dev>
References: <431207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431207#issuecomment-3446975014
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been something that's been hard to reproduce and pinpoint.

Basically, something's hogging the GPU. Try a different kernel. If not, forget about DRM rendering on stage 1.
