From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Firefox: 156.0.1 -> 157.0; 153.3.0esr -> 153.4.0esr; drop 140esr
Date: Mon, 28 Sep 2026 21:39:48 +0000
Message-ID: <567873.c5879246558@nixpkgs.nixlore.dev>
In-Reply-To: <567873@nixpkgs.nixlore.dev>
References: <567873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567873#issuecomment-5879246558
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream Zotero is unfortunately a little slow on that front (you don't wanna look up how long they stayed at earlier ESR versions), and because it essentially modifies internal Firefox files, it really has to match. The good part: upstream is getting faster with releasing new versions.

If we don't wanna drop Zotero (and based on the issues I get there are at least some users out there), we will have ESR 140 for the foreseeable future (even if we switch back to a binary package). As such, we can just preserve 140 for now and mark it as insecure instead...
