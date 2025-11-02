From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ipopt: cleanup
Date: Sun, 02 Nov 2025 10:31:11 +0000
Message-ID: <453929.c3477850291@nixpkgs.nixlore.dev>
In-Reply-To: <453929@nixpkgs.nixlore.dev>
References: <453929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453929#issuecomment-3477850291
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These removed enable* flags are enabled by default and not referenced in nixpkgs. If anyone need manually set some flags off (e.g. some component not avaialble on exotic platforms) , i can add them back.
