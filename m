From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwinfo: 25.4 -> 25.5
Date: Thu, 13 Aug 2026 18:52:36 +0000
Message-ID: <550878.c5285048586@nixpkgs.nixlore.dev>
In-Reply-To: <550878@nixpkgs.nixlore.dev>
References: <550878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550878#issuecomment-5285048586
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oof you're right. share/bash-completion wasn't part of the bin output. I created https://github.com/NixOS/nixpkgs/pull/552376 to replace this PR, so that bash completion is added correctly.
