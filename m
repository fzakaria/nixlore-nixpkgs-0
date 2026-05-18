From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renpy: 8.5.2.26010301-unstable-2026-03-27 -> 8.5.3.26051504-unstable-2026-05-17
Date: Mon, 18 May 2026 01:28:50 +0000
Message-ID: <520702.c4473394640@nixpkgs.nixlore.dev>
In-Reply-To: <520702@nixpkgs.nixlore.dev>
References: <520702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520702#issuecomment-4473394640
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure is due to #514566. Dependency chain: renpy <- zenity <- libadwaita <- appstream.
