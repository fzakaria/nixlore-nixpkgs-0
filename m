From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.gss: fix build
Date: Fri, 29 Aug 2025 13:18:26 +0000
Message-ID: <436189.c3237017225@nixpkgs.nixlore.dev>
In-Reply-To: <436189@nixpkgs.nixlore.dev>
References: <436189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436189#issuecomment-3237017225
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found https://lists.gnu.org/archive/html/help-libidn/2021-07/msg00006.html which mentions a similar problem on Cygwin.  Generally I find that musl problems tend to actually be not-Glibc problems, so I'd expect it to have probably been the same fix.
