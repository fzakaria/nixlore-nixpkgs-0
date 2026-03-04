From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinc: 1.0.36 -> 1.0.37
Date: Wed, 04 Mar 2026 17:00:14 +0000
Message-ID: <496201.c3998859109@nixpkgs.nixlore.dev>
In-Reply-To: <496201@nixpkgs.nixlore.dev>
References: <496201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496201#issuecomment-3998859109
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to use the nixosTest with `package = pkgs.tinc;` to validate this bump. That didn't work. But since i then noticed that it also doesn't work with the old version no relevant knowledge was gained. Since i'm not an actice user of this package i'll leave it there.

Commenting this so that others, who may try do the same, are warned that you would have to do at least some digging to get that working (JFTR i've done zero digging at all).
