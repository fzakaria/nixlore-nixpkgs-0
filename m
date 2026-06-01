From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] brlcad: 7.38.2 -> 7.42.2
Date: Mon, 01 Jun 2026 06:27:19 +0000
Message-ID: <515775.c4590084776@nixpkgs.nixlore.dev>
In-Reply-To: <515775@nixpkgs.nixlore.dev>
References: <515775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515775#issuecomment-4590084776
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, slimming it in `postFetch` would help.  (note that it will change the hash of the source, too.)
