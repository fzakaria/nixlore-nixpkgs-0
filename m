From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add support connections via Multipath TCP
Date: Mon, 06 Apr 2026 12:18:23 +0000
Message-ID: <430438.r4061907039@nixpkgs.nixlore.dev>
In-Reply-To: <430438@nixpkgs.nixlore.dev>
References: <430438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430438#pullrequestreview-4061907039
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> On the other hand, it makes it easier to configure the web server using a configuration file.

Well, there's always a balance to be found between supporting every single use-case (i.e. making it seamingly "easy" to 
configure things) and keeping code maintainable.

In this case I don't see the benefit of adding optioins for a __fork__ of nginx when you can also use the `extra_parameters` optiion to set this.

:-1: from me.
