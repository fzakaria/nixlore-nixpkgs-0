From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: construct package set with overrideScope
Date: Sun, 31 May 2026 11:39:43 +0000
Message-ID: <526304.c4586575314@nixpkgs.nixlore.dev>
In-Reply-To: <526304@nixpkgs.nixlore.dev>
References: <526304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526304#issuecomment-4586575314
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AssertionError: caldav matches more than one derivation: ['home-assistant.python3Packages.caldav', 'home-assistant.python3Packages.caldav_2']

This is new. Not backportable, so https://github.com/NixOS/nixpkgs/pull/526308
