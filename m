From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 259.3 -> 259.5
Date: Fri, 13 Mar 2026 18:55:43 +0000
Message-ID: <499420.c4057307844@nixpkgs.nixlore.dev>
In-Reply-To: <499420@nixpkgs.nixlore.dev>
References: <499420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499420#issuecomment-4057307844
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nikstur I think you miss the point; it's not about fixing `libgudev`'s tests, it's about fixing an upstream bug that could affect other things. Obviously we wouldn't do this unless upstream acknowledged it as a bug. But we need to decide if we think it is an upstream bug before we file one.
