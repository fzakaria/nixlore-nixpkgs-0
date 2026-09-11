From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beszel: 0.18.7 -> 0.20.0
Date: Fri, 11 Sep 2026 14:17:42 +0000
Message-ID: <561555.r5179634018@nixpkgs.nixlore.dev>
In-Reply-To: <561555@nixpkgs.nixlore.dev>
References: <561555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561555#pullrequestreview-5179634018
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The issue with all new failing tests seems to be duplicate route registration, which get's resolved with adding the no_ui flag
