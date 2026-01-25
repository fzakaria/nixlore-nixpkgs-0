From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] en-croissant: 0.11.1 -> 0.12.2
Date: Sun, 25 Jan 2026 12:36:06 +0000
Message-ID: <483350.c3796582766@nixpkgs.nixlore.dev>
In-Reply-To: <483350@nixpkgs.nixlore.dev>
References: <483350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483350#issuecomment-3796582766
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It might just be that my sound setup is very scuffed, but sound isn't playing for me...

You need to test this in combination with the updated tauri hook from #483356 for the sound to actually work. If you run with `GST_DEBUG=2 ./result/bin/en-croissant`, you should see messages about the `asset` protocol not being handled correctly whenever the app tries to play a sound.
