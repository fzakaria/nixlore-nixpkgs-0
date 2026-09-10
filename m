From: "Parry-97" <Parry-97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unsloth-desktop: add updateScript, fix runtime gaps; 0.1.804-beta -> 0.1.806-beta
Date: Thu, 10 Sep 2026 22:18:19 +0000
Message-ID: <560589.c5626189654@nixpkgs.nixlore.dev>
In-Reply-To: <560589@nixpkgs.nixlore.dev>
References: <560589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560589#issuecomment-5626189654
X-GitHub-Login: Parry-97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, if you're still up for it for one last time, we could go lower and try with `G_MESSAGES_DEBUG=all GNUTLS_DEBUG_LEVEL=3 unsloth-desktop 2>&1 | tee unsloth-glib-debug.log` for very low level logging experiment for any TLS or DNS failure towards HF
