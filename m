From: "puetzk" <puetzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.qtmultimedia: patch for pipewire and other
Date: Wed, 11 Mar 2026 04:15:07 +0000
Message-ID: <490318.c4036196989@nixpkgs.nixlore.dev>
In-Reply-To: <490318@nixpkgs.nixlore.dev>
References: <490318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490318#issuecomment-4036196989
X-GitHub-Login: puetzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure what Pipewire is used for here.

pipewire or pulseaudio are the two supported linux implemtations for a QAudioSink. There's also an ALSA one but it's simultaneously experimental and deprecated (i.e. it doesn't work great and nobody intends to fix that). There's also QPipewireAudioSource that can be used for screen captures with sound.
