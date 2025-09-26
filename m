From: "hexchen" <hexchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cross-seed: 6.13.1 -> 6.13.5
Date: Fri, 26 Sep 2025 23:57:50 +0000
Message-ID: <446472.c3340827867@nixpkgs.nixlore.dev>
In-Reply-To: <446472@nixpkgs.nixlore.dev>
References: <446472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446472#issuecomment-3340827867
X-GitHub-Login: hexchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out this breaks the tests due to an upstream issue with a migration. I've opened an issue there and am working on a fix. https://github.com/cross-seed/cross-seed/issues/1052
