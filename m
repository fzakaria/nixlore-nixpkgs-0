From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: frigate: preset-vulkan requires ffmpeg-full
Date: Sat, 18 Jul 2026 14:26:17 +0000
Message-ID: <432298.c5011613347@nixpkgs.nixlore.dev>
In-Reply-To: <432298@nixpkgs.nixlore.dev>
References: <432298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432298#issuecomment-5011613347
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.16.0 landed quite a while ago, so if you hit this issue pass the required ffmpeg package into `services.frigate.ffmpeg.settings.ffmpeg.path`
