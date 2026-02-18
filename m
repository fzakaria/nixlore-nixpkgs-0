From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skyemu: comply with freedesktop icon specification
Date: Wed, 18 Feb 2026 21:36:35 +0000
Message-ID: <491528.c3923346612@nixpkgs.nixlore.dev>
In-Reply-To: <491528@nixpkgs.nixlore.dev>
References: <491528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491528#issuecomment-3923346612
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmmmmmm, the highest I've seen is 1024 otherwise, which I hadn't touched, but that size is at least attested across a decent number of packages. I'm not sure what the right call is, the spec itself doesn't mention a maximum, but hicolor's index.theme seems to only list through to 512, but I'm not sure if that actually stops higher ones from being utilized though, nix itself installs 1024 ones too so you'd think this is for a sensible reason.

someone more knowledgeable about this should probably weigh in, but for the record I'm fine running a second treewide to resize "too large" icons, if we just want to leave that as a future thing to sort out. It'll be much easier to catch after these PRs anyway, plus I doubt there will be many of them in comparison to this treewide.
