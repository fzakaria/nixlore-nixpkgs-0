From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bazel [darwin]
Date: Fri, 16 Jan 2026 02:19:36 +0000
Message-ID: <471868.c3757797868@nixpkgs.nixlore.dev>
In-Reply-To: <471868@nixpkgs.nixlore.dev>
References: <471868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471868#issuecomment-3757797868
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Availability warnings were made into errors by https://github.com/NixOS/nixpkgs/pull/445119. That was done to allow a newer SDK to be used without accidentally using newer APIs unguarded on older deployment targets. Otherwise, packages that statically detect features could misdetect support for newer APIs and break on the minimum deployment target supported by nixpkgs.

The fix for 25.11 was backported in https://github.com/NixOS/nixpkgs/pull/472159. Is this still an issue?
