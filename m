From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vrcx: 2025.10.27 -> 2025.11.16
Date: Sun, 16 Nov 2025 22:25:41 +0000
Message-ID: <462383.c3539425610@nixpkgs.nixlore.dev>
In-Reply-To: <462383@nixpkgs.nixlore.dev>
References: <462383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462383#issuecomment-3539425610
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given the new `--no-updater` flag it may be a good idea to wrap the binary and add it as a launch param and then expose it as a enabled by default override, other than that LGTM.

added the `--no-updater` flag in the wrapper, I don't think having an option to re-enable the updater makes sense in this package, iirc it doesn't work anyway
