From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gershwin-textedit: init at 4-unstable-2026-07-07
Date: Sun, 23 Aug 2026 05:43:55 +0000
Message-ID: <555307.c5384463684@nixpkgs.nixlore.dev>
In-Reply-To: <555307@nixpkgs.nixlore.dev>
References: <555307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555307#issuecomment-5384463684
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting  a new build error for some reason, also I think the version number may be wrong. The compiled project ends up having a different version number than the source code.

EDIT: Figured it out, looks like I was referencing the build ver of the ci env that comes with this. The actual version is still locked at v4 per the original application.
