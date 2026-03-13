From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vikunja: add user/group, allow secret management
Date: Fri, 13 Mar 2026 10:58:10 +0000
Message-ID: <499488.c4054277920@nixpkgs.nixlore.dev>
In-Reply-To: <499488@nixpkgs.nixlore.dev>
References: <499488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499488#issuecomment-4054277920
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I don't know as much about systemd, so take my questions with a grain of salt)

Is this the canonical way to solve this? How are other services handling this?

I assume you're injecting secrets to files and then tell Vikunja to read the secrets from these files?
