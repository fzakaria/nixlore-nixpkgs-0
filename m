From: "gabevenberg" <gabevenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: add option to disable STEP compression.
Date: Fri, 14 Nov 2025 15:23:05 +0000
Message-ID: <460055.c3533272674@nixpkgs.nixlore.dev>
In-Reply-To: <460055@nixpkgs.nixlore.dev>
References: <460055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460055#issuecomment-3533272674
X-GitHub-Login: gabevenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why does disabling it break caching? Or, what do you mean it breaking caching?

According to the [pr that implemented compression](https://github.com/NixOS/nixpkgs/pull/248517), hydra cannot cache build artifacts greater than 2Gb.
