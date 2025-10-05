From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alpaca: 6.1.7 -> 8.1.1
Date: Sun, 05 Oct 2025 02:08:03 +0000
Message-ID: <447776.r3302138969@nixpkgs.nixlore.dev>
In-Reply-To: <447776@nixpkgs.nixlore.dev>
References: <447776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447776#pullrequestreview-3302138969
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is missing some dependencies that are needed for text to speech, see https://github.com/NixOS/nixpkgs/pull/420698/files.

One thing to note about TTS, we did face an issue where the text to speech audio was "cutting" off during playback and haven't been able to find the culprit yet (which is not a problem with the official flatpak).
