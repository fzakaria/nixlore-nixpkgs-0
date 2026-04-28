From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems.equals: only filter functions once
Date: Tue, 28 Apr 2026 00:14:54 +0000
Message-ID: <513844.c4331399720@nixpkgs.nixlore.dev>
In-Reply-To: <513844@nixpkgs.nixlore.dev>
References: <513844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513844#issuecomment-4331399720
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It surprises me a bit that the stats don’t look significantly better here than in https://github.com/NixOS/nixpkgs/actions/runs/24053542532?pr=507394 (though I only skimmed). I wonder if that one would unambiguously win out if its function was inlined. Weird, since it seems like it should be doing strictly more allocations.
