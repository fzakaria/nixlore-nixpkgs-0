From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: mark as insecure due to accepting eMudhra TLS certs
Date: Sun, 08 Nov 2026 03:18:21 +0000
Message-ID: <584791.c6716623411@nixpkgs.nixlore.dev>
In-Reply-To: <584791@nixpkgs.nixlore.dev>
References: <584791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584791#issuecomment-6716623411
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps, the exact cause I'm not sure of. I saw a PR for blink-qt (#577808) which uses qtwebengine that changed the certs to come from ours, but they had explicitly vendored certs.  I'm unsure if qutebrowser's comes from qtwebengine, some Python dependency, or a combo of both.
