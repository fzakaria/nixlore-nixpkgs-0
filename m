From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vivaldi: 26.05 8.1.4087.48 undefined symbol: av_dynamic_hdr_smpte2094_app5_to_t35
Date: Wed, 15 Jul 2026 16:21:31 +0000
Message-ID: <542284.c4982863714@nixpkgs.nixlore.dev>
In-Reply-To: <542284@nixpkgs.nixlore.dev>
References: <542284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542284#issuecomment-4982863714
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.ffmpeg.org/gitweb/ffmpeg.git/commit/6ba6db4f195c15c7b4fbca7ec29a5d18a390aee1 introduces the missing function.

**Edit**: Presumably it won't show up until ffmpeg 8.2 is released. Not sure if minor versions get backported in nixpkgs. Could we revert the vivaldi version bump, or is that iffy on security grounds? Revert and mark insecure??
