From: "TheGameProfi" <TheGameProfi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scraparr: Init at 2.2.2
Date: Mon, 21 Jul 2025 08:49:24 +0000
Message-ID: <426115.c3095769600@nixpkgs.nixlore.dev>
In-Reply-To: <426115@nixpkgs.nixlore.dev>
References: <426115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426115#issuecomment-3095769600
X-GitHub-Login: TheGameProfi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that we already have exportarr, which might be sufficient for you requirements. But I'd like to hear why we need both of them.

Hey there, I'm the author of Scraparr.
The main difference between Scraparr and Exportarr right now is that Scraparr runs all jobs within a single instance, instead of needing one per service like Exportarr does.

We're also currently in the process of adding support for additional services that Exportarr doesn't support yet.
