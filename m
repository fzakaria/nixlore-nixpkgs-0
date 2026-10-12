From: "Cleboost" <Cleboost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] craft-fonts: init at 0.1.0
Date: Mon, 12 Oct 2026 08:33:18 +0000
Message-ID: <572622.c6120651548@nixpkgs.nixlore.dev>
In-Reply-To: <572622@nixpkgs.nixlore.dev>
References: <572622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572622#issuecomment-6120651548
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@airone01 Added \`installFonts\` (fonts under \`$out/share/fonts/\` per #495640). Kept \`$out/fonts/\` as upstream for ArtCraft \`CRAFT_FONTS_DIR\` (see [gaelj’s example](https://github.com/NixOS/nixpkgs/commit/0569ce4ec1825fa04466537c38282d2e640eedcf) and app derivations). Rebased on current \`master\`.
