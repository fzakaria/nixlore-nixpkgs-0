From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Sat, 17 Oct 2026 21:36:21 +0000
Message-ID: <569770.c6241505105@nixpkgs.nixlore.dev>
In-Reply-To: <569770@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#issuecomment-6241505105
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this out for a few hours today. The opencode CLI/TUI worked for me. The diff otherwise looks reasonable at this point.

I couldn't get opencode-desktop to do anything useful, though. It opens a window showing only the "OpenCode" splash text, with no visible sessions, menus, or other UI.

I'm not sure whether this is a packaging issue, an upstream desktop issue, or something specific to my setup (perhaps related to existing v1 configuration? I've not used opencode-desktop v1, but I have used opencode CLI v1.)

Has anyone tested opencode-desktop from this PR successfully? Are there any setup or migration steps I might be missing?
