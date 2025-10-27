From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comet-gog_heroic: 0.2.0 -> 0.4.1
Date: Mon, 27 Oct 2025 08:13:57 +0000
Message-ID: <441131.c3449997274@nixpkgs.nixlore.dev>
In-Reply-To: <441131@nixpkgs.nixlore.dev>
References: <441131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441131#issuecomment-3449997274
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A solution would be to either remove the updateScript conditionally for the heroic variant or just set an updateScript version regex to only match 0.2.* if `comet-gog_kind == "heroic"` (to at least get automatic patch updates)
