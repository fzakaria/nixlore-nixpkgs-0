From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tomato-c: 0-unstable-2025-11-11 -> 1.2.2
Date: Sat, 07 Nov 2026 14:09:05 +0000
Message-ID: <583702.c6707977525@nixpkgs.nixlore.dev>
In-Reply-To: <583702@nixpkgs.nixlore.dev>
References: <583702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583702#issuecomment-6707977525
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's kinda rude to just remove the current maintainer without notice

also there is already pr opened with update - https://github.com/NixOS/nixpkgs/pull/547225 
there i added few missing pieces i found here, mainly missing runHook's, changed license from plus to only and libs for dlopen (it worked without this on nixos, so i didn't notice its needed)

also i thought that miniaudio is cross platform and works on macos too, so why changing platform from unix to linux?
