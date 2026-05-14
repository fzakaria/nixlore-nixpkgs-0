From: "lordkiwiz" <lordkiwiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: libGLX_mesa returns NULL FBConfigs after llvm-21.1.8 toolchain drift on nixpkgs-unstable
Date: Thu, 14 May 2026 15:30:47 +0000
Message-ID: <518574.c4452137096@nixpkgs.nixlore.dev>
In-Reply-To: <518574@nixpkgs.nixlore.dev>
References: <518574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518574#issuecomment-4452137096
X-GitHub-Login: lordkiwiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I might be having the same issue. Not running KDE, but cosmic. Cosmic starts fine, though steam remains black and games refuse to start. Running glxinfo show that OpenGL renderer string is llvm instead of my graphics card.
This behaviour started exactly when mesa got updated from 26.0.4 to 26.0.5.
