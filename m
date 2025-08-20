From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxManualConfig: kernelPatches are not applied in patchPhase
Date: Wed, 20 Aug 2025 12:34:05 +0000
Message-ID: <435248.c3206132907@nixpkgs.nixlore.dev>
In-Reply-To: <435248@nixpkgs.nixlore.dev>
References: <435248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435248#issuecomment-3206132907
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is likely an issue with structuredAttrs, `patch` in `kernelPatches` can't be a list and it working like that was always an accident.
