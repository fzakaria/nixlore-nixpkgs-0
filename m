From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve systemd creds support for radicle
Date: Thu, 15 Jan 2026 22:30:23 +0000
Message-ID: <475836.c3757205240@nixpkgs.nixlore.dev>
In-Reply-To: <475836@nixpkgs.nixlore.dev>
References: <475836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475836#issuecomment-3757205240
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp As promised, here is another PR which attempts to illustrate the value of having a shared abstraction for this stuff: https://github.com/eliasvasylenko/nixpkgs/pull/1

It adds the capability to the keycloak module to use LoadCredentialEncrypted (& SetCredential etc.) where previously it only supported LoadCredential. Including one option nested in a submodule which allows arbitrary keycloak settings to be encrypted. The mkCredentialOption utility makes this a dead-simple change.
