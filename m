From: "Soup-64" <Soup-64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: piper-tts
Date: Tue, 07 Oct 2025 18:20:56 +0000
Message-ID: <449596.c3378058037@nixpkgs.nixlore.dev>
In-Reply-To: <449596@nixpkgs.nixlore.dev>
References: <449596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449596#issuecomment-3378058037
X-GitHub-Login: Soup-64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ucd-tools` is the one that breaks the job, I think it's pulled in by espeak-ng though there may be more broken deps.
