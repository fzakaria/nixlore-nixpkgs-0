From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: Add warning when Rust JSON format is used
Date: Tue, 22 Jul 2025 17:55:11 +0000
Message-ID: <427521.c3104105939@nixpkgs.nixlore.dev>
In-Reply-To: <427521@nixpkgs.nixlore.dev>
References: <427521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427521#issuecomment-3104105939
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that nixpkgs doesn't use it much. This is for external API consumers. Unfortunately nixpkgs, the repo, while monorepo-like, is not the only user of Nixpkgs the API.
