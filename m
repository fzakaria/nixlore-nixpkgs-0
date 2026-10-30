From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tumbler: fix gdk-pixbuf hook with SVG thumbnails
Date: Fri, 30 Oct 2026 15:05:52 +0000
Message-ID: <578895.c6526002634@nixpkgs.nixlore.dev>
In-Reply-To: <578895@nixpkgs.nixlore.dev>
References: <578895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578895#issuecomment-6526002634
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`librsvg` propagates `gdk-pixbuf` :shrug: 

I prefer having it listed since `gdk-pixbuf` is a [direct](https://github.com/search?q=repo%3Axfce-mirror%2Ftumbler+gdk-pixbuf&type=code) dependency of `tumbler`.
