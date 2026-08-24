From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] update netbird server modules
Date: Mon, 24 Aug 2026 12:46:30 +0000
Message-ID: <487367.c5395387740@nixpkgs.nixlore.dev>
In-Reply-To: <487367@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367#issuecomment-5395387740
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently merged the addition of the netbird-combined package in https://github.com/NixOS/nixpkgs/pull/554815

After stumbling through the complexity of the current module, I realized I still didn't have a fully working setup and pivoted to setting up the combined. I've been proving a private module for this out and had planned to submit it once I've got a bit more runtime on it.

> So maybe it would be better if we would also add the combined binary as a nix package and use that in each netbird component. 

The combined binary takes a config that manages everything. I'm not sure I'd try and use it in each component, but instead create a new standalone module.
