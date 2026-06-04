From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxpwa: fix build failure with wrapper
Date: Thu, 04 Jun 2026 14:19:33 +0000
Message-ID: <525720.c4623012406@nixpkgs.nixlore.dev>
In-Reply-To: <525720@nixpkgs.nixlore.dev>
References: <525720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525720#issuecomment-4623012406
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Commit [1da3ca7](https://github.com/NixOS/nixpkgs/commit/1da3ca73732263dc0473f0d64ccdfa810eaa1fac) introduced a better way to disable the automatic update checker by writing to `$out/${libDir}/is-packaged-app` this directory isn't present for `firefoxpwa` this PR simply creates this empty directory so the file creating won't fail.

There's something I don't understand. Isn't `$out` supposed to be read-only? How can the file creation succeed then?
