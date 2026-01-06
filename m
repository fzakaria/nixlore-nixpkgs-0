From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gkermit: init at 2.01
Date: Tue, 06 Jan 2026 03:00:16 +0000
Message-ID: <477027.r3629165738@nixpkgs.nixlore.dev>
In-Reply-To: <477027@nixpkgs.nixlore.dev>
References: <477027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477027#pullrequestreview-3629165738
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You're still missing `runHook`s for buildPhase, and since you aren't referencing the attribute, you don't need to use finalAttrs 

Your commits should be reworded as well to fit convention:
- maintainers: add nwf
- gkermit: init at 2.01
