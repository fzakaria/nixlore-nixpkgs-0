From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osu-lazer-bin: fix opengl renderer on nvidia + wayland
Date: Sat, 15 Nov 2025 22:31:31 +0000
Message-ID: <462052.c3536989677@nixpkgs.nixlore.dev>
In-Reply-To: <462052@nixpkgs.nixlore.dev>
References: <462052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462052#issuecomment-3536989677
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks! though i have no proper hardware to test this

do you think it’d be better to guard ro-bind-try under a flag similar to nativeWayland?
