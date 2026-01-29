From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: move icons to spec-compilant location
Date: Thu, 29 Jan 2026 20:43:27 +0000
Message-ID: <482031.r3724949405@nixpkgs.nixlore.dev>
In-Reply-To: <482031@nixpkgs.nixlore.dev>
References: <482031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482031#pullrequestreview-3724949405
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I found the xpm extension and the 176x176 size weird, and I checked https://specifications.freedesktop.org/icon-theme-spec/icon-theme-spec-latest.html.
XPM is an old format, new icons shouldn't be using this but it's supported. It doesn't specify sizes, but from other packages 176x176 is non standard.
I think it's fine, but we may want to convert it to other resolutions and/or formats.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
