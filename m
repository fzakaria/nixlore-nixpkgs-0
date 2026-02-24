From: "wariuccio" <wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mqtt-exporter: fix build using newer prometheus-client
Date: Tue, 24 Feb 2026 18:30:52 +0000
Message-ID: <493716.c3953947885@nixpkgs.nixlore.dev>
In-Reply-To: <493716@nixpkgs.nixlore.dev>
References: <493716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493716#issuecomment-3953947885
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream now depends on the latest `prometheus-client`. This means that we can update to the [latest release (`v1.11.2`)](https://github.com/kpetremann/mqtt-exporter/releases/tag/v1.11.2) and we can get rid of all the patches we're adding on top of `1.9.0`.

@fabaff I don't have time to open a new PR with the upgrade right now but I can do it tomorrow.
