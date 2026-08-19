From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6ct: add kdeSupport patch
Date: Wed, 19 Aug 2026 14:42:42 +0000
Message-ID: <553358.c5343735514@nixpkgs.nixlore.dev>
In-Reply-To: <553358@nixpkgs.nixlore.dev>
References: <553358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553358#issuecomment-5343735514
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If people want to use these patches/this fork, they could just override the `src` attribute of qt6ct, ideally in an overlay. qt6ct is small enough where a binary cache doesn't matter *too* much.

Or use the NUR package that was mentioned in https://github.com/NixOS/nixpkgs/issues/489021#issuecomment-4886083999
