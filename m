From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brave{,-origin}: fix libraries Chromium loads at runtime
Date: Tue, 06 Oct 2026 14:15:32 +0000
Message-ID: <569716.c6018213729@nixpkgs.nixlore.dev>
In-Reply-To: <569716@nixpkgs.nixlore.dev>
References: <569716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569716#issuecomment-6018213729
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The performance is visible when, for example, doing VA-API video playback, which was broken before and fellback to CPU instead.
