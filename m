From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,chromedriver: 155.0.8059.84 -> 156.0.8078.47
Date: Sat, 24 Oct 2026 08:03:37 +0000
Message-ID: <576960.c6381764873@nixpkgs.nixlore.dev>
In-Reply-To: <576960@nixpkgs.nixlore.dev>
References: <576960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576960#issuecomment-6381764873
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am building the system with `config.fetchedSourceNameDefault = "full"` (which intentionally refetches sources to catch stale links) and I'm seeing the same 404. https://github.com/NixOS/nixpkgs/pull/576960#issuecomment-6372346827 does fix the fetch for me.

Do you know if `+archive` is explicitly documented to work for unauthenticated users?
