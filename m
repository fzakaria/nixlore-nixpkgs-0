From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: fall back to the default profile CA bundle on Linux; prefer /etc bundle on Darwin
Date: Thu, 22 Oct 2026 02:32:39 +0000
Message-ID: <570263.c6331270029@nixpkgs.nixlore.dev>
In-Reply-To: <570263@nixpkgs.nixlore.dev>
References: <570263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570263#issuecomment-6331270029
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I'm not clear on is: _do we want to see this backported_? It's a behavioral change, but one that allows to avoid using the potentially insecure Nix profile bundle in particular scenarios (under sudo). (I'm talking about Darwin part of the change; Linux change doesn't have this security angle.)
