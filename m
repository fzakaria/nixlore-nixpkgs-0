From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: fix taskbar/launcher badge count on Linux
Date: Sun, 04 Oct 2026 17:38:17 +0000
Message-ID: <567882.c5982656221@nixpkgs.nixlore.dev>
In-Reply-To: <567882@nixpkgs.nixlore.dev>
References: <567882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567882#issuecomment-5982656221
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From commit message:

> Note upstream Electron removed this mechanism entirely in Electron 44
(see https://github.com/NixOS/nixpkgs/issues/529862), so this fix is only effective while signal-desktop
tracks electron_43.

Signal was already bumped to use electron 44 in https://github.com/NixOS/nixpkgs/pull/569033 so this doesn't make sense.
