From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] podman-desktop: patch for deadlock on darwin
Date: Tue, 02 Jun 2026 07:42:55 +0000
Message-ID: <526224.c4599885410@nixpkgs.nixlore.dev>
In-Reply-To: <526224@nixpkgs.nixlore.dev>
References: <526224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526224#issuecomment-4599885410
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to note here as well, I've opened the bug report upstream: https://github.com/podman-desktop/podman-desktop/issues/17686

And thank's for the suggestion, you're right about the default state which would not solve the deadlock - I just tried with their latest development build, and by default issue is still there...
