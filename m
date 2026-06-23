From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lixPackageSets.latest.lix
Date: Tue, 23 Jun 2026 23:05:27 +0000
Message-ID: <534713.c4784231536@nixpkgs.nixlore.dev>
In-Reply-To: <534713@nixpkgs.nixlore.dev>
References: <534713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534713#issuecomment-4784231536
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's just the newly added "performance patch" that caused the breakage; the src override is superflous. See above PR for a "clean" workaround.
