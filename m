From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Building MSVC software natively
Date: Fri, 01 Aug 2025 15:25:32 +0000
Message-ID: <429679.c3144952516@nixpkgs.nixlore.dev>
In-Reply-To: <429679@nixpkgs.nixlore.dev>
References: <429679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429679#issuecomment-3144952516
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: Make another tracking issue after this one for reducing the scope in which we rely on xwin

xwin currently downloads everything for us. This probably isn't required because the manifest includes sha256 of various items. So we could throw those in a FOD, then let xwin just do the unpacking and "splatting"
