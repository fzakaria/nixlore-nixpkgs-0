From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: fall back to the default profile CA bundle on Linux; prefer /etc bundle on Darwin
Date: Fri, 09 Oct 2026 18:34:02 +0000
Message-ID: <570263.c6086956521@nixpkgs.nixlore.dev>
In-Reply-To: <570263@nixpkgs.nixlore.dev>
References: <570263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570263#issuecomment-6086956521
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We already started discussing this in #472492. IMHO, I'd prefer not to do this. I like to be able to point to different CA bundles in the nix store and not a global one in /etc.

Sry, misread this. The other PR was about a global config file.
