From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 26.0.6 -> 26.1.0
Date: Wed, 27 May 2026 09:50:21 +0000
Message-ID: <517610.c4553427110@nixpkgs.nixlore.dev>
In-Reply-To: <517610@nixpkgs.nixlore.dev>
References: <517610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517610#issuecomment-4553427110
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though if this state holds, we'd better free Hydra's resources from those attempts at least, probably by `.meta` adjustments.

EDIT: fixed by PR https://github.com/NixOS/nixpkgs/pull/519195
