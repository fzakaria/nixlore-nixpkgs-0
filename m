From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] Major updates 2025-08-05
Date: Fri, 08 Aug 2025 02:49:49 +0000
Message-ID: <431074.c3166398163@nixpkgs.nixlore.dev>
In-Reply-To: <431074@nixpkgs.nixlore.dev>
References: <431074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431074#issuecomment-3166398163
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [ ]  ttfautohint-py is broken because of a switch of (bundled?) library to a bundled executable: [fonttools/ttfautohint-py@1a84788](https://github.com/fonttools/ttfautohint-py/commit/1a84788cfe512c612ced2dcdf83be6750fbc6f05)

Backed out of this update. Too complicated a change for a bulk update.
