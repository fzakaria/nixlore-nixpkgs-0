From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noise-repellent: 0.2.3 -> 0.2.5
Date: Wed, 14 Jan 2026 21:54:16 +0000
Message-ID: <480161.c3751889031@nixpkgs.nixlore.dev>
In-Reply-To: <480161@nixpkgs.nixlore.dev>
References: <480161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480161#issuecomment-3751889031
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why it doesn't build anymore on the mac.
I asked upstream: https://github.com/lucianodato/noise-repellent/issues/140#issuecomment-3751786989

Maybe I should make this pkg linux only, since I don't think there are many people that use lv2 on a mac anyway, and then if someone wants to fix the build on the mac, they can change the meta.platforms back.
