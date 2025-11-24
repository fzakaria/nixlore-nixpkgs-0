From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uptime-kuma: 1.23.16 -> 2.0.2
Date: Mon, 24 Nov 2025 11:40:27 +0000
Message-ID: <455928.c3570374050@nixpkgs.nixlore.dev>
In-Reply-To: <455928@nixpkgs.nixlore.dev>
References: <455928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455928#issuecomment-3570374050
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JulienMalka I'm not 100% sure what the underlying reason was tbh. The sqlite database was corrupted, but I have no idea *why*. I had previously been using a docker container for uptime kuma and migrated to nixos at some point iirc.

But there are other people complaining about this migration failing: https://github.com/louislam/uptime-kuma/issues/5281

From what I have read in that issue, there seems to be a way to restart the migration without restoring from a backup (not sure how safe it is). Perhaps we could just update the package and hopefully whoever has errors can fix them manually? Not amazing, but avoids all this complexity which will be hard to maintain.

Whatever you prefer, just let me know so I can adjust this PR. However, given the 25.11 branch-off is tomorrow (today?), it'd be great to have a potential "breaking change" merged before that, otherwise we'll be stuck with v1 on stable for 6 more months.
