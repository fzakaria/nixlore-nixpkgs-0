From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garage_2: 2.3.0 -> 2.4.1
Date: Mon, 07 Sep 2026 00:28:00 +0000
Message-ID: <560668.c5563371294@nixpkgs.nixlore.dev>
In-Reply-To: <560668@nixpkgs.nixlore.dev>
References: <560668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560668#issuecomment-5563371294
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There appears to be an issue causing garage 2.4.0 to crash if the consul discovery is used:

https://git.deuxfleurs.fr/Deuxfleurs/garage/issues/1416

That hoewer is apparently related to the patch we backported on top of 2.3.0 already so there probably is no further regression here since it's already broken with our 2.3.0 :melting_face:
