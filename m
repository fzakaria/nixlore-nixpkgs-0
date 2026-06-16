From: "smissingham" <smissingham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brave-origin: init at 1.91.157
Date: Tue, 16 Jun 2026 16:56:39 +0000
Message-ID: <511131.c4721236557@nixpkgs.nixlore.dev>
In-Reply-To: <511131@nixpkgs.nixlore.dev>
References: <511131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511131#issuecomment-4721236557
X-GitHub-Login: smissingham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of June 4th, [Brave Origin is No Longer Beta](https://brave.com/blog/brave-origin/)

Since then, their release contents have changed a little
- There is non-beta release packages for this now
- There is a linux-arm64 release version
[See release 1.91.173](https://github.com/brave/brave-browser/releases/tag/v1.91.173)

May I suggest this move toward packaging the non-beta release, and including targeting aarch64-linux system?

[Here was my open PR for that version before finding this thread](https://github.com/NixOS/nixpkgs/pull/532364#issuecomment-4721082667)


@buckley310 I suspect this probably answers some of your questions around how they will go forward with releasing these side by side
