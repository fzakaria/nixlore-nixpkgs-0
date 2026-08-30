From: "gromif" <gromif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: euphonica: album covers fail to load and are repeatedly cached
Date: Sun, 30 Aug 2026 15:48:42 +0000
Message-ID: <557510.c5469677938@nixpkgs.nixlore.dev>
In-Reply-To: <557510@nixpkgs.nixlore.dev>
References: <557510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557510#issuecomment-5469677938
X-GitHub-Login: gromif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is my MPD configuration:
```
music_directory     "/mnt/drive_a/Music"
playlist_directory  "/home/alex/.local/share/mpd/playlists"
db_file             "/home/alex/.local/share/mpd/tag_cache"
state_file          "/home/alex/.local/share/mpd/state"
sticker_file        "/home/alex/.local/share/mpd/sticker.sql"

bind_to_address     "127.0.0.1"

audio_output {
  type "pipewire"
  name "PipeWire"
  dsd  "yes"
}
audio_output {
  type      "fifo"
  name      "visualiser"
  path      "/tmp/mpd.fifo"
  format    "44100:16:2"
}
```
