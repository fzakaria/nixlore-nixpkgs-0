From: "kajusnau" <kajusnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alpaca: 6.1.7 -> 8.1.1
Date: Mon, 06 Oct 2025 07:31:34 +0000
Message-ID: <447776.c3370284896@nixpkgs.nixlore.dev>
In-Reply-To: <447776@nixpkgs.nixlore.dev>
References: <447776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447776#issuecomment-3370284896
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is missing some dependencies that are needed for text to speech, see https://github.com/NixOS/nixpkgs/pull/420698/files.
> 
> One thing to note about TTS, we did face an issue where the text to speech audio was "cutting" off during playback and haven't been able to find the culprit yet (which is not a problem with the official flatpak).

I've been able to reproduce the TTS cutting off issue, and, like you mentioned, the culprit doesn't seem obvious.
