From: "Valerie9686" <Valerie9686@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidromePlugins.audiomuseai: init at 8
Date: Wed, 20 May 2026 19:01:19 +0000
Message-ID: <522214.c4501684789@nixpkgs.nixlore.dev>
In-Reply-To: <522214@nixpkgs.nixlore.dev>
References: <522214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522214#issuecomment-4501684789
X-GitHub-Login: Valerie9686
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @OriCat101 do you want to put this into draft until you're confident it's good?

I am I had the IP set to the wrong host and my ADHD acted faster than my brain could think. I can confirm that it works 😅

```shell
Mai 20 21:00:06 smf navidrome[2521803]: time="2026-05-20T21:00:06+02:00" level=info msg="[AudioMuse] Plugin registered successfully (id: audiomuseai)" plugin=audiomuseai
Mai 20 21:00:06 smf navidrome[2521803]: time="2026-05-20T21:00:06+02:00" level=info msg="[AudioMuse] GetSimilarSongsByTrack called for track ID: oDc7465J9XjjjEYAutaq6E, Name: Paintbucket, Artist: Vylet Pony feat. Namii" plugin=audiomuseai
Mai 20 21:00:06 smf navidrome[2521803]: time="2026-05-20T21:00:06+02:00" level=info msg="[AudioMuse] Calling similar_tracks API: http://127.0.0.1:8000/api/similar_tracks?eliminate_duplicates=true&item_id=oDc7465J9XjjjEYAutaq6E&n=100&radius_similarity=true" plugin=audiomuseai
Mai 20 21:00:06 smf navidrome[2521803]: time="2026-05-20T21:00:06+02:00" level=info msg="[AudioMuse] API response status: 200" plugin=audiomuseai
Mai 20 21:00:06 smf navidrome[2521803]: time="2026-05-20T21:00:06+02:00" level=info msg="[AudioMuse] Successfully parsed 100 similar tracks" plugin=audiomuseai
Mai 20 21:00:06 smf navidrome[2521803]: time="2026-05-20T21:00:06+02:00" level=info msg="[AudioMuse] Returning 100 songs to Navidrome" plugin=audiomuseai
Mai 20 21:00:06 smf navidrome[2521803]: time="2026-05-20T21:00:06+02:00" level=info msg="Streaming file" artist="Vy....
```
