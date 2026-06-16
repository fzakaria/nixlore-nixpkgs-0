From: "flashonfire" <flashonfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxicloud: 0.6.0 -> 0.7.0
Date: Tue, 16 Jun 2026 08:23:25 +0000
Message-ID: <532090.r4504523239@nixpkgs.nixlore.dev>
In-Reply-To: <532090@nixpkgs.nixlore.dev>
References: <532090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532090#pullrequestreview-4504523239
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Don't merge this, the new version uses hardcoded path to find locales instead of relying on  the OXICLOUD_STATIC_PATH env var
It panics on startup
I will open an issue / pr upstream to fix this
