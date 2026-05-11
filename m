From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jextract-21
Date: Mon, 11 May 2026 23:01:28 +0000
Message-ID: <474341.c4425849730@nixpkgs.nixlore.dev>
In-Reply-To: <474341@nixpkgs.nixlore.dev>
References: <474341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474341#issuecomment-4425849730
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SharzyL @Avimitin I think we should just remove `jextract-21` as it is obsolete and unsupported.  And FFM itself wasn't final until JDK 22 which is also unsupported. I think we should focus on a JDK 25 version (LTS) and a PR for that should be coming soon.
