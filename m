From: "Mowerick" <Mowerick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notion-electron: init at 2.1.0
Date: Thu, 04 Jun 2026 18:49:15 +0000
Message-ID: <526394.c4625150042@nixpkgs.nixlore.dev>
In-Reply-To: <526394@nixpkgs.nixlore.dev>
References: <526394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526394#issuecomment-4625150042
X-GitHub-Login: Mowerick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is some bug in upstream that is doing unsafe calls on undefined ENV variables. Is fixed but we still have to wait for a new version to be tagged then new init will be openend. https://github.com/anechunaev/notion-electron/issues/116
