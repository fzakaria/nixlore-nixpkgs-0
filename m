From: "XDuskAshes" <XDuskAshes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenAsar: Does not play GIFs or videos
Date: Mon, 06 Apr 2026 18:43:52 +0000
Message-ID: <507233.c4194280011@nixpkgs.nixlore.dev>
In-Reply-To: <507233@nixpkgs.nixlore.dev>
References: <507233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507233#issuecomment-4194280011
X-GitHub-Login: XDuskAshes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cgreene3902:
> I think this might be 2 issues combined with something being broken in Discord's H264 playback and OpenAsar's OpenH264. I've noticed that Discord version 0.0.130 on unstable (26.05) some GIFs only loop one time, even without OpenAsar or Vencord, but rolling back to 25.11 which is on version 0.0.127 is fine. I found this closed Vencord [issue](https://github.com/Vendicated/Vencord/issues/4082) mentioning H264 not playing, H265 playback with only audio, and some GIFs also not playing. Someone linked this recently closed [issue](https://github.com/GooseMod/OpenAsar/issues/229) mentioning OpenH264 being broken, which looks like it was fixed upstream and could be related to H264 videos and GIFs not playing with OpenAsar being enabled right now.

Discord being Discord, noted. Keeping the issue open for now in case it persists after a hopeful fix.
