From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ppsspp: 1.20.4 -> 2.0
Date: Thu, 10 Dec 2026 05:25:05 +0000
Message-ID: <600103.c7576060317@nixpkgs.nixlore.dev>
In-Reply-To: <600103@nixpkgs.nixlore.dev>
References: <600103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600103#issuecomment-7576060317
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210052505.QXKg7im9SlmdmpwN7xIiQ4pwiu3lQ7yfX04LH8F5lPo@z>

After further investigation I'd say we probably should drop the `useSystemFfmpeg` flag. It builds after dropping the stale patches, but it has compatibility issues during audio/video playback.
