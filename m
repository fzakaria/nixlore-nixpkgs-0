From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: fix rpath to match actual libffmpeg.so location
Date: Fri, 31 Jul 2026 05:27:32 +0000
Message-ID: <542467.c5139599872@nixpkgs.nixlore.dev>
In-Reply-To: <542467@nixpkgs.nixlore.dev>
References: <542467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542467#issuecomment-5139599872
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please note that this fix only applies when vivaldi-ffmpeg-codecs is not enabled (must proprietaryCodecs = false). The issue you're encountering may be related to the version of the vivaldi-ffmpeg-codecs package.
