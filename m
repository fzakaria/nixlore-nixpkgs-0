From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulsar: 1.129.0 -> 1.130.1
Date: Wed, 28 Jan 2026 05:33:06 +0000
Message-ID: <483732.c3809088592@nixpkgs.nixlore.dev>
In-Reply-To: <483732@nixpkgs.nixlore.dev>
References: <483732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483732#issuecomment-3809088592
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much! I have mostly migrated to zed, so I am a bit slow on reviewing this... On the other hand, is pulsar going to be safe again, after:
- https://github.com/pulsar-edit/pulsar/pull/1367
- https://blog.pulsar-edit.dev/posts/20251202-savetheclocktower-pulsar-on-electron-30/

is released? That would be great news and the package can be redistributed through hydra.

**Update:** oh but it seems by Nixpkgs standard, electron 30 is probably still a bit too old (it would be difficult to build it from source).
