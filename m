From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shairport-sync: use new names of pipewire and pulseaudio backends
Date: Fri, 06 Mar 2026 14:53:04 +0000
Message-ID: <497238.r3904165449@nixpkgs.nixlore.dev>
In-Reply-To: <497238@nixpkgs.nixlore.dev>
References: <497238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497238#pullrequestreview-3904165449
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.shairport-sync.settings.general.output_backend` is not required to be set so add a fallback that is does not turn into unneeded eval errors.
