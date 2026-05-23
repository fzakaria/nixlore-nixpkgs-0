From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extism-js: build from source
Date: Sat, 23 May 2026 23:03:57 +0000
Message-ID: <500048.c4526758091@nixpkgs.nixlore.dev>
In-Reply-To: <500048@nixpkgs.nixlore.dev>
References: <500048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500048#issuecomment-4526758091
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have broken darwin builds. I have attempted a fix in https://github.com/NixOS/nixpkgs/pull/523442, but it doesn't appear to work (I've tried a bunch of other stuff as well). Perhaps someone with more darwin knowledge can look into it?

Not really a problem for Immich since it does not currently support darwin anyway.
