From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] goose-cli: 1.28.0 -> 1.47.0; goose-desktop: init at 1.47.0
Date: Sat, 15 Aug 2026 10:28:38 +0000
Message-ID: <511735.c5301818704@nixpkgs.nixlore.dev>
In-Reply-To: <511735@nixpkgs.nixlore.dev>
References: <511735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511735#issuecomment-5301818704
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@asiantuntija I folded in the current CLI update, maintainer registration, and desktop adaptation with your authorship preserved. The desktop diff also corrected the ACP schema path to `../crates/goose`; I kept its behavior and only removed stale comments and a commented-out install line. Combined head is `827f848edbf8`; worker runs are linked in the updated PR body.
