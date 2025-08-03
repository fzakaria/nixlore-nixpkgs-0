From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamma-launcher: init at 2.5
Date: Sun, 03 Aug 2025 03:09:18 +0000
Message-ID: <430510.r3081615875@nixpkgs.nixlore.dev>
In-Reply-To: <430510@nixpkgs.nixlore.dev>
References: <430510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430510#pullrequestreview-3081615875
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few things need to be fixed up. There should be isolation between the python module and the down-stream consumers, then some "norms" that are done (hash vs. sha256, no more `with lib;`, changelog for the updates).
