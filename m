From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lean4: pin cmake deps via cmake-content.json; add updateScript
Date: Thu, 02 Jul 2026 16:20:50 +0000
Message-ID: <537536.c4867903191@nixpkgs.nixlore.dev>
In-Reply-To: <537536@nixpkgs.nixlore.dev>
References: <537536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537536#issuecomment-4867903191
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, but it's a PITA to maintain because one has to keep track of the dependencies, there is no way to let the bot automate this. This is my intention with buildCMakePackage.

Au contraire:) The approach I'm describing is compatible with the r-ryantm bot, avoids all of the inherent instabilities of "one big FOD", and makes maintenance much easier by virtue of splitting up the derivation and so not having to deal with hidden dependencies' configuration and compilation (e.g. mimalloc) errors inside one big fragile derivation. "Divide an conquer", if you will
