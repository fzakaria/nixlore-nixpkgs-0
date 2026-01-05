From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: 1.24.0 -> 1.25.95-dev
Date: Mon, 05 Jan 2026 18:56:23 +0000
Message-ID: <476425.c3711698326@nixpkgs.nixlore.dev>
In-Reply-To: <476425@nixpkgs.nixlore.dev>
References: <476425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476425#issuecomment-3711698326
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We do not typically update to development versions. Any specific reason this can’t wait for 1.26.0 to be released?

It isn't desperately needed but 1.26.0 comes with Fibocom 850-GL support.

Right now I've tried to bump it locally (along with the needed dependencies) but devdoc fails to generate and GTK unit tests time out.
