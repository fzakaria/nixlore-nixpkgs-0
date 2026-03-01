From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ergochat: Use Type=notify-reload
Date: Sun, 01 Mar 2026 07:42:22 +0000
Message-ID: <495455.c3979428615@nixpkgs.nixlore.dev>
In-Reply-To: <495455@nixpkgs.nixlore.dev>
References: <495455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495455#issuecomment-3979428615
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, back when this module was added there was no `reloadTriggers`, and `reloadIfChanged` won't work because the path `/etc/ergo.yaml` never changes

- https://github.com/NixOS/nixpkgs/pull/157329
