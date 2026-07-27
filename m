From: "aykborstelmann" <aykborstelmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.jdk: Wrong popup positions with 25.0.2-b432.48
Date: Mon, 27 Jul 2026 14:07:51 +0000
Message-ID: <530364.c5092374949@nixpkgs.nixlore.dev>
In-Reply-To: <530364@nixpkgs.nixlore.dev>
References: <530364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530364#issuecomment-5092374949
X-GitHub-Login: aykborstelmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Besides switching to x server, another (lighter) workaround is to set `-Dwayland.true.popups=false` in the vmoptions.
