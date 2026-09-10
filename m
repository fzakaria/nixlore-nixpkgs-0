From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhwy: fix CMake config
Date: Thu, 10 Sep 2026 19:10:21 +0000
Message-ID: <561975.c5624046694@nixpkgs.nixlore.dev>
In-Reply-To: <561975@nixpkgs.nixlore.dev>
References: <561975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561975#issuecomment-5624046694
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`--replace-fail "\''${_IMPORT_PREFIX}/lib" "$out/lib"` is a less cursed way to quote that.
