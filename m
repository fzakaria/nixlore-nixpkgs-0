From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord-canary: stuck at installing update with openasar enabled
Date: Thu, 30 Apr 2026 19:09:10 +0000
Message-ID: <515106.c4355447960@nixpkgs.nixlore.dev>
In-Reply-To: <515106@nixpkgs.nixlore.dev>
References: <515106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515106#issuecomment-4355447960
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was expected: https://github.com/NixOS/nixpkgs/pull/507728#pullrequestreview-4142611715

I think `meta.broken = isDistro && withOpenASAR;` is correct here until upstream supports the new distros format (which I think they are trying: https://github.com/GooseMod/OpenAsar/commit/6232c4f44ddf26d1256ae201aa539eadccd71b24). This is shipped in latest unstable (https://ocfox.me/nixpkgs-tracker?pr=511424). But I don't think upstream fixed it entirely just yet...
