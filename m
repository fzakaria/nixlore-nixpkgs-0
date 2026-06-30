From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: fix build without PulseAudio support
Date: Tue, 30 Jun 2026 12:06:39 +0000
Message-ID: <529290.r4600133855@nixpkgs.nixlore.dev>
In-Reply-To: <529290@nixpkgs.nixlore.dev>
References: <529290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529290#pullrequestreview-4600133855
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This dates back to at least 8391241e0c90c8e5ee90d86d6cc1c9146e575768. Can you elaborate as to why you are opting out of `pulseSupport` in your configuration?

Unless there is a particularly good reason to do so, I'd rather remove support for this more or less user-facing override altogether.
