From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nzbhydra2: build JAR from source
Date: Fri, 05 Dec 2025 17:41:39 +0000
Message-ID: <467584.c3617863731@nixpkgs.nixlore.dev>
In-Reply-To: <467584@nixpkgs.nixlore.dev>
References: <467584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467584#issuecomment-3617863731
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't get around to explain this yesterday, but to give some more context:
Upstream is building native images  using GraalVM on most platforms. I fiddled a lot to get this running using our build infrastructure but ultimately got stuck, so I decided to stick to the base Maven build PR for now.
