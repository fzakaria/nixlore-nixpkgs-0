From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update patchance 1.1.0 to 1.4.0
Date: Fri, 19 Jun 2026 03:02:12 +0000
Message-ID: <533120.c4748123108@nixpkgs.nixlore.dev>
In-Reply-To: <533120@nixpkgs.nixlore.dev>
References: <533120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533120#issuecomment-4748123108
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems it propagates from ffmpeg? What in the dependency chain actually needs ffmpeg?

Seems like:
> openapv -> ffmpeg -> chromaprint -> pipewire/openal/gst-plugins-bad -> qtmultimedia/qtwebengine/qtspeech -> python3.13-pyqt6 -> patchance
