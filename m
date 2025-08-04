From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] homepage-dashboard: 1.3.2 -> 1.4.6
Date: Mon, 04 Aug 2025 19:35:42 +0000
Message-ID: <430906.c3152096024@nixpkgs.nixlore.dev>
In-Reply-To: <430906@nixpkgs.nixlore.dev>
References: <430906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430906#issuecomment-3152096024
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this is broken. The nixos module is writing the config files in the right place, but the app isn't reading them, hence the failing test. Converting to draft.
