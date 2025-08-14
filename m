From: "schoettl" <schoettl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/lasuite-docs: minimal enableNginx configuration has CORS problems
Date: Thu, 14 Aug 2025 07:38:18 +0000
Message-ID: <433567.c3187303178@nixpkgs.nixlore.dev>
In-Reply-To: <433567@nixpkgs.nixlore.dev>
References: <433567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433567#issuecomment-3187303178
X-GitHub-Login: schoettl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick reply!

So the latest package update PR is already [merged in unstable](https://nixpk.gs/pr-tracker.html?pr=426422) – so the patch should be included?

Hmm... still doesn't work with latest unstable.

With the DJANGO_* settings you quoted above, it indeed switches to HTTP but the API now returns 500 Internal Server Error. From the journal logs it looks like OIDC needs to be set up.  I thought I can get around it for simple testing... but I'll see if I can get it work with our Keycloak.
