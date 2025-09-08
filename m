From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iwd: get rid of readline segfault
Date: Mon, 08 Sep 2025 12:48:12 +0000
Message-ID: <429221.c3266146457@nixpkgs.nixlore.dev>
In-Reply-To: <429221@nixpkgs.nixlore.dev>
References: <429221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429221#issuecomment-3266146457
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let's hope no other affected packages

connman is too (due to having the same author?) and could use the same readline patch
