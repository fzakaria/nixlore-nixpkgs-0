From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eas-cli: 16.32.0 -> 18.7.0
Date: Tue, 24 Mar 2026 00:20:38 +0000
Message-ID: <502838.c4114556298@nixpkgs.nixlore.dev>
In-Reply-To: <502838@nixpkgs.nixlore.dev>
References: <502838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502838#issuecomment-4114556298
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The binary fails to start without including `nodejs` in your environment packages. This was already an issue and is addressed in #502875.
