From: "kryzar" <kryzar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: requireSageTests defaults to true, forcing sage-tests builds
Date: Wed, 01 Jul 2026 18:49:24 +0000
Message-ID: <536700.c4859068869@nixpkgs.nixlore.dev>
In-Reply-To: <536700@nixpkgs.nixlore.dev>
References: <536700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536700#issuecomment-4859068869
X-GitHub-Login: kryzar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot, that's very helpful.

Though the Hydra caching not being there when you update happens quite a lot, but I don't think you (sage maintainers) can do much about that... Is there a native way to say something along the lines of "only do the update if sage has been cached and is available on hydra" or should one write a script if they want this?
