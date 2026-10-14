From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 26.08 -> 26.09.3
Date: Wed, 14 Oct 2026 16:53:02 +0000
Message-ID: <573799.c6173613861@nixpkgs.nixlore.dev>
In-Reply-To: <573799@nixpkgs.nixlore.dev>
References: <573799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573799#issuecomment-6173613861
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AI was used only to add a patch to fix the build for `ki`, which relied on now-removed APIs. Upstream hasn't received a release in nearly 3 years, so it's probably worth asking whether it's actually worth keeping around anymore?

While it is true that development for `ki` has stopped, it's important to me as I find it quite useful and I haven't found any other tools that do what it does. Also, it has a very small maintenance cost as it only broke a handful of times since its addition and patching it hasn't been difficult.

So, yes. It is to me and as the maintainer I am ready to make sure it keeps working.
