From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflare-warp{,-headless}: fix `updateScript` shell script
Date: Sun, 18 Jan 2026 22:42:43 +0000
Message-ID: <481417.c3765829090@nixpkgs.nixlore.dev>
In-Reply-To: <481417@nixpkgs.nixlore.dev>
References: <481417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481417#issuecomment-3765829090
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm working on adding macOS support to this package in another PR. I was wondering why the version is specified as `2025.10.186` and not `2025.10.186.0`.

The PR in question, in case it's helpful: https://github.com/NixOS/nixpkgs/pull/481432. I updated the links to remove the `.0` but didn't touch `updateScript` because that's being handled here
