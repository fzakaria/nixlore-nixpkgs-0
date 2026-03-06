From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shairport-sync: use new names of pipewire and pulseaudio backends
Date: Fri, 06 Mar 2026 15:16:43 +0000
Message-ID: <497238.c4012346484@nixpkgs.nixlore.dev>
In-Reply-To: <497238@nixpkgs.nixlore.dev>
References: <497238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497238#issuecomment-4012346484
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, I didn't think about that. Thanks! Should I also check if `general` is defined? I mean something like this: `(config.services.shairport-sync.settings.general or {}).output_backend or null != ...`

The `or` keyword does that already for you, no need for nested `or`'s.
