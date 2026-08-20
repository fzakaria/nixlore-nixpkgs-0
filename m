From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/soju: Replace enableMessageLogging with messageStoreDriver
Date: Thu, 20 Aug 2026 00:14:53 +0000
Message-ID: <552962.c5349572442@nixpkgs.nixlore.dev>
In-Reply-To: <552962@nixpkgs.nixlore.dev>
References: <552962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552962#issuecomment-5349572442
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wondering whether we should make the "db" backend the default (by branching on stateVersion) given that it is soju's own default.
