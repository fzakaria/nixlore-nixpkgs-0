From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ollama: Doesn't declaratively remove unused models
Date: Tue, 18 Nov 2025 04:58:22 +0000
Message-ID: <462585.c3545038093@nixpkgs.nixlore.dev>
In-Reply-To: <462585@nixpkgs.nixlore.dev>
References: <462585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462585#issuecomment-3545038093
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally these semi-stateful/ensured state modules will avoid deleting files, regardless if they were added in an imperative or declarative way.
