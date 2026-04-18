From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3-shadercross: 0-unstable-2026-03-01 -> 0-unstable-2026-04-11
Date: Sat, 18 Apr 2026 07:53:23 +0000
Message-ID: <509175.c4273174415@nixpkgs.nixlore.dev>
In-Reply-To: <509175@nixpkgs.nixlore.dev>
References: <509175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509175#issuecomment-4273174415
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> seems `-DBUILD_SHARED_LIBS` was removed? I do not know enough cmake to understand how to pivot to `TARGET SDL3::SDL3-shared`

This would be picked up automatically from the SDL cmake files. I switched to specifying build types explicitly.
