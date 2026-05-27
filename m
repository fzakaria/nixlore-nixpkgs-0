From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv4: use ffmpeg-headless
Date: Wed, 27 May 2026 17:30:16 +0000
Message-ID: <524863.c4556972136@nixpkgs.nixlore.dev>
In-Reply-To: <524863@nixpkgs.nixlore.dev>
References: <524863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524863#issuecomment-4556972136
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No with how MLT exposes ffmpeg to applications it requires the full package just 1 example is Kdenlive/Shotcut(or other video editors using mlt framework) with headless they would lose the hardware encode/decode used for their video production due to stripping out VA-API and VDPAU there are additional considerations just figured I'd give an example it's integration is much deeper than what my understanding of OpenCV's to be which my understanding is it uses ffmpeg just to expose the codecs which are available in headless
