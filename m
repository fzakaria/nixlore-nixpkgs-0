From: "DSeeLP" <DSeeLP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shairport-sync: use new names of pipewire and pulseaudio backends
Date: Fri, 06 Mar 2026 14:59:35 +0000
Message-ID: <497238.c4012247979@nixpkgs.nixlore.dev>
In-Reply-To: <497238@nixpkgs.nixlore.dev>
References: <497238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497238#issuecomment-4012247979
X-GitHub-Login: DSeeLP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I didn't think about that. Thanks!
Should I also check if `general` is defined?
I mean something like this: `(config.services.shairport-sync.settings.general or {}).output_backend or null != ...`
