From: "vitor-mariano" <vitor-mariano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regex-tui: 0.2.0 -> 0.6.0
Date: Sat, 22 Nov 2025 10:19:12 +0000
Message-ID: <463635.c3566421435@nixpkgs.nixlore.dev>
In-Reply-To: <463635@nixpkgs.nixlore.dev>
References: <463635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463635#issuecomment-3566421435
X-GitHub-Login: vitor-mariano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yzhou216 I suspect it's a problem with ELF header. We may prevent this setting `CGO_ENABLED = 0;` to `buildGoModule` in `package.nix`. Can you make this change?
