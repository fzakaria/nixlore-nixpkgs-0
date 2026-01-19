From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] anki: fix importing file crash
Date: Mon, 19 Jan 2026 15:09:41 +0000
Message-ID: <481574.c3768794466@nixpkgs.nixlore.dev>
In-Reply-To: <481574@nixpkgs.nixlore.dev>
References: <481574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481574#issuecomment-3768794466
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't looked into this a lot, but I do know that the `wrapGAppsHook` is only needed when a gtk file picker is used. That's a system thing not an Anki (which is a Qt app) thing, so it may not make sense to have the hook in everyone's Anki.
