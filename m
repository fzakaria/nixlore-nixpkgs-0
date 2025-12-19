From: "cjab" <cjab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: fix pkg-config wayland and zlib dependencies
Date: Fri, 19 Dec 2025 19:46:20 +0000
Message-ID: <472434.c3676321206@nixpkgs.nixlore.dev>
In-Reply-To: <472434@nixpkgs.nixlore.dev>
References: <472434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472434#issuecomment-3676321206
X-GitHub-Login: cjab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks. Could you patch the meson files instead, it should be clearer diff and more easily upstreamable ([example](https://gitlab.gnome.org/GNOME/gimp/-/merge_requests/2037)).
> 
> Also, are you sure all of those changes are required? I only see the following:

Ah yep, you're right. wayland-client.h is the only header exposed in the public headers. I'll just move that one. I'll also move it up the chain to the meson files. Bear with me, I'm very new to meson. Thanks for the feedback! 😄
