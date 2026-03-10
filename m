From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Tue, 10 Mar 2026 21:46:11 +0000
Message-ID: <492341.c4034670986@nixpkgs.nixlore.dev>
In-Reply-To: <492341@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#issuecomment-4034670986
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you confirm it's working for you? If so, can you tell us your exact process, using one of the music-assistant test mp3s as the audio file? That seems like a fair target for an integration test...

I've been using it on top of Sonos streaming with IKEA Symfonisk speakers and some random m4a and mp3 from my library, streams from Soundcloud and Jellyfin. Some songs can't be played but I also have that with upnp and I believe sometimes the Symfonisk have problems with certain codecs or files.

I don't own any Apple hardware, so I can just test with 3rd party hardware.

> $ nix run github:SuperSandro2000/nixpkgs/music-assistant-airplay#libraop -- -pair 192.168.1.203

My speakers do not need to be paired. They can "just" play when you are in the network.

---

I am now looking into the build failures.
