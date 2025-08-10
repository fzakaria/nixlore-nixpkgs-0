From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fex: 2507.1 -> 2508.1
Date: Sun, 10 Aug 2025 00:06:57 +0000
Message-ID: <431921.c3172250170@nixpkgs.nixlore.dev>
In-Reply-To: <431921@nixpkgs.nixlore.dev>
References: <431921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431921#issuecomment-3172250170
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> **suggestion**: Drop the qt5 dependency and use qt6

Sure, I'll test it and if it works I'll add it to this PR. This should make it possible to cross-compile as well. It's also a good time for me to make Qt optional (enabled by default) since I've been meaning to do it for a while now, e.g. to avoid pulling in Qt dependencies in server/headless contexts.
