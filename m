From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gancio: 1.26.1 -> 1.27.0
Date: Mon, 08 Sep 2025 07:26:34 +0000
Message-ID: <440602.c3264960297@nixpkgs.nixlore.dev>
In-Reply-To: <440602@nixpkgs.nixlore.dev>
References: <440602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440602#issuecomment-3264960297
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build is failing due to gancio `yarn.lock` not being up-to-date with `package.json` on `1.27.0`
This has been fixed but no release happened since (despite request), so we can add a patch or wait a little bit more. 
(cf. https://framagit.org/les/gancio/-/issues/418#note_2235101)
