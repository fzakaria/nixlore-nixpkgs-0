From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: frigate: preset-vulkan requires ffmpeg-full
Date: Tue, 19 Aug 2025 15:57:51 +0000
Message-ID: <432298.c3201325298@nixpkgs.nixlore.dev>
In-Reply-To: <432298@nixpkgs.nixlore.dev>
References: <432298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432298#issuecomment-3201325298
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/434881 (frigate 0.16.0) you will be able to configure a custom ffmpeg package. The default will still be `ffmpeg-headless`, but this is a reasonable workaround.

https://github.com/user-attachments/assets/81a1c4be-b409-44f6-bb59-09f3ad82e792
