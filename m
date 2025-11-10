From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webcord(-vencord): bump electron to v37
Date: Mon, 10 Nov 2025 23:06:44 +0000
Message-ID: <459739.c3514263656@nixpkgs.nixlore.dev>
In-Reply-To: <459739@nixpkgs.nixlore.dev>
References: <459739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459739#issuecomment-3514263656
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The same update script would have to be copied into `webcord-vencord`'s directory and the path adjusted of course.

This was incorrect on my part, I forgot `webcord-vencord` was just an override of `webcord`. So we'll want to not-set any update script for `webcord-vencord`.
My change above should suffice instead.
