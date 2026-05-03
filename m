From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installFonts: error about woff files being present
Date: Sun, 03 May 2026 21:36:07 +0000
Message-ID: <504978.r4216867497@nixpkgs.nixlore.dev>
In-Reply-To: <504978@nixpkgs.nixlore.dev>
References: <504978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504978#pullrequestreview-4216867497
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

approved too early last time, I don't know why you've supplied two strings to nixErrorLog suddenly. we need to exit 1 so that the build can't silently succeed
