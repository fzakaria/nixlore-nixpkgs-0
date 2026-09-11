From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses.eclipse-platform: 4.40 -> 4.41
Date: Fri, 11 Sep 2026 02:28:35 +0000
Message-ID: <561783.c5628545027@nixpkgs.nixlore.dev>
In-Reply-To: <561783@nixpkgs.nixlore.dev>
References: <561783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561783#issuecomment-5628545027
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All flavors of eclipse build for me on x86_64, but some refuse to launch because they want Java 25 rather than Java 21.  Considering going straight to Java 26, but that's somewhat surprisingly not packaged in nixpkgs yet.

(Well, Temurin 26 is, but OpenJDK 26 is not.)
