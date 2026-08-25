From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald: migrate to RFC 42-style settings
Date: Tue, 25 Aug 2026 05:26:15 +0000
Message-ID: <536538.c5405903944@nixpkgs.nixlore.dev>
In-Reply-To: <536538@nixpkgs.nixlore.dev>
References: <536538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536538#issuecomment-5405903944
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco, I think the points from your review are addressed now. The release note changes and typed options are gone. `Audit=keep` is preserved with `mkOptionDefault`, storage follows systemd's default, and the tests now cover the override priority directly. Could you take another look?
