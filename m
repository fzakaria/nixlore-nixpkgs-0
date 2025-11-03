From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {nixos/,}.tt-rss: drop
Date: Mon, 03 Nov 2025 11:11:51 +0000
Message-ID: <448401.c3479994636@nixpkgs.nixlore.dev>
In-Reply-To: <448401@nixpkgs.nixlore.dev>
References: <448401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448401#issuecomment-3479994636
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 it's not easy to migrate the db properly. There is a [migrator](https://github.com/robertdahlem/export_ttrss) but it requires some tricks, and after it you will get duplicated entries since tt-rss and freshrss use different unique keys for articles. Freshrss also had kind of abandoned half-working youtube plugin (and I mostly watch it through rss), so I eventually decided to switch to miniflux :)
