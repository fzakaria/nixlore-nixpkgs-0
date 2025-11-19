From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] celluloid: use mpv-unwrapped
Date: Wed, 19 Nov 2025 21:14:45 +0000
Message-ID: <463164.c3554660616@nixpkgs.nixlore.dev>
In-Reply-To: <463164@nixpkgs.nixlore.dev>
References: <463164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463164#issuecomment-3554660616
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It now pulls in a binaryNativeCode dep librusty_v8

I don't think that is a reason within itself except if you are a purist. Reducing security by providing nodejs instead of deno is worse than this.

But I can understand that celluloid wants to link to a plain mpv with less dependencies for which I think this is a good change.
