From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] closure-compiler: Add $JAVA_ARGS breakout to tweak the JVM
Date: Sun, 19 Jul 2026 22:39:08 +0000
Message-ID: <539324.c5017642873@nixpkgs.nixlore.dev>
In-Reply-To: <539324@nixpkgs.nixlore.dev>
References: <539324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539324#issuecomment-5017642873
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I can tell, Java seems to be rather bare when it comes to configuring the runtime via env vars. There is CLASSPATH and JAVA_HOME. Everything else in my search results seems to be custom.

I'll change it to NIX_JAVA_ARGS just in case though
