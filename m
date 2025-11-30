From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: envoy
Date: Sun, 30 Nov 2025 20:25:58 +0000
Message-ID: <438433.c3593299376@nixpkgs.nixlore.dev>
In-Reply-To: <438433@nixpkgs.nixlore.dev>
References: <438433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438433#issuecomment-3593299376
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Urgh, that's fine. The main problem here is that I changed it to bundle literally every Bazel dep, which really really bloated out the dep closure size. We can fix it by at least deleting some of them, but last I checked the build fails without pulling at least some undetermined set of them.
