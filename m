From: "epetousis" <epetousis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirtd: allow passt-based networking
Date: Wed, 11 Feb 2026 04:47:11 +0000
Message-ID: <473249.c3882091307@nixpkgs.nixlore.dev>
In-Reply-To: <473249@nixpkgs.nixlore.dev>
References: <473249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473249#issuecomment-3882091307
X-GitHub-Login: epetousis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to add `passt` to the `binPath` of the libvirt package? I think that would allow using `passt` within user sessions, rather than requiring people to use the system session.
