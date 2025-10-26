From: "gabevenberg" <gabevenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KiCAD: renamed step to stpz breaks interoperability with other OS versions
Date: Sun, 26 Oct 2025 13:25:22 +0000
Message-ID: <450219.c3448519021@nixpkgs.nixlore.dev>
In-Reply-To: <450219@nixpkgs.nixlore.dev>
References: <450219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450219#issuecomment-3448519021
X-GitHub-Login: gabevenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, maybe leaving behind symlinks to the compressed files with the names of the .step files would be a solution? Kicad shouldn't care that the extension of the files doesn't match the actual format...

Never mind... Kicad does care when the extension doesn't match the format, even hard-linking the .step and .stpZ files together doesn't fix things.
