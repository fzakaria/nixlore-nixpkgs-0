From: "w-lfchen" <w-lfchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: 1.12.7 -> 1.13.4
Date: Thu, 30 Jul 2026 17:50:44 +0000
Message-ID: <547472.r4821719864@nixpkgs.nixlore.dev>
In-Reply-To: <547472@nixpkgs.nixlore.dev>
References: <547472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547472#pullrequestreview-4821719864
X-GitHub-Login: w-lfchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream uses electron 43 according to their release notes

my basic tests worked with nixpkgs' electron 41, which will be updated to 43 in #545971
i'm not sure whether a pin to 43 is needed, but i can add one; that won't be an issue
