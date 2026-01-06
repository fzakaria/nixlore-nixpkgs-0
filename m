From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: Add termios2 patches for glibc 2.42 compat
Date: Tue, 06 Jan 2026 20:28:37 +0000
Message-ID: <471270.c3716207005@nixpkgs.nixlore.dev>
In-Reply-To: <471270@nixpkgs.nixlore.dev>
References: <471270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471270#issuecomment-3716207005
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am nervous about applying patches before they have been accepted upstream, because that can mean we never get rid of them. Do we know why these have not progressed further?

Hmm, does this apply here though?
This is merely a compat fix that will have to happen upstream sooner or later as well given the rollout of glibc 2.42.
