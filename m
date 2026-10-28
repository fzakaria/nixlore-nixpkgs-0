From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchelf: Launching any JACK clients cause segmentation faults. (originally filed as pipewire)
Date: Wed, 28 Oct 2026 06:56:55 +0000
Message-ID: <579810.c6462765672@nixpkgs.nixlore.dev>
In-Reply-To: <579810@nixpkgs.nixlore.dev>
References: <579810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579810#issuecomment-6462765672
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, that's not very informative. Just to make sure there's no disk corruption nonsense, can you try running `nix-store --verify --check-contents`?
