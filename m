From: "jackboykin" <jackboykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_9{,-headless,-full}: init at 9.0
Date: Wed, 05 Aug 2026 15:45:40 +0000
Message-ID: <549291.c5193982298@nixpkgs.nixlore.dev>
In-Reply-To: <549291@nixpkgs.nixlore.dev>
References: <549291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549291#issuecomment-5193982298
X-GitHub-Login: jackboykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#549282 merged, closing now.

At present the glslc fix here is missing in master, but hopefully added soon per @jopejoe1 in the other PR conversation.

I still think not bringing in an inert libnpp and exposing a withOnnxruntime argument are worthy additions.
