From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-imap-mailstat-exporter: 0.7.2 -> 0.7.6
Date: Mon, 16 Nov 2026 10:58:42 +0000
Message-ID: <588905.c6914511810@nixpkgs.nixlore.dev>
In-Reply-To: <588905@nixpkgs.nixlore.dev>
References: <588905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588905#issuecomment-6914511810
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (it's not being loaded into grafana anymore it seems, but that seems like a longer-standing problem in my deployment and not an issue in the exporter)

(confirmed that was a local thing, apparently the metric names changes at some point and I didn't notice yet - seems unrelated to this update)
