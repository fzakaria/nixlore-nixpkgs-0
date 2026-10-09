From: "pcressant" <pcressant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode/vscodium: accessibility signal sounds do not work without libpulseaudio
Date: Fri, 09 Oct 2026 21:37:42 +0000
Message-ID: <540782.c6089678347@nixpkgs.nixlore.dev>
In-Reply-To: <540782@nixpkgs.nixlore.dev>
References: <540782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540782#issuecomment-6089678347
X-GitHub-Login: pcressant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Following up on this issue, since the question about libpulseaudio seems to have been clarified.

I'd like to emphasize that this is an accessibility issue, not merely a missing sound effect.

Accessibility signal sounds (formerly audio cues) provide important contextual information to screen reader users, including errors, warnings, breakpoints, and other editor events. Without them, visually impaired users lose an important source of feedback, which significantly degrades the usability of VS Code and VSCodium.

Both packages are affected on NixOS, while the feature works correctly on Arch Linux. Making libpulseaudio available at runtime restores the expected behavior.

Could a maintainer clarify where the proper fix belongs, whether in the shared VS Code packaging infrastructure or in the individual packages?

I'd really like to see this fixed in Nixpkgs rather than maintain a local overlay indefinitely.

Thanks!
