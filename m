From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: processing: 3D sketch can no longer run on x86_64-linux
Date: Sat, 21 Mar 2026 17:16:58 +0000
Message-ID: <501949.c4103752364@nixpkgs.nixlore.dev>
In-Reply-To: <501949@nixpkgs.nixlore.dev>
References: <501949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501949#issuecomment-4103752364
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like adding libXxf86vm to the runtime package dependencies fixes the issue for me, at least with your example code.
