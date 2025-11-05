From: "rszyma" <rszyma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airshipper: fix panic on wayland
Date: Wed, 05 Nov 2025 20:16:56 +0000
Message-ID: <458641.c3493170874@nixpkgs.nixlore.dev>
In-Reply-To: <458641@nixpkgs.nixlore.dev>
References: <458641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458641#issuecomment-3493170874
X-GitHub-Login: rszyma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, isn't the `patchelf` on line 115 is unnecessary now? I've removed it.
